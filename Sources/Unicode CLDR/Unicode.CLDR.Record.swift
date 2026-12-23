extension Unicode.CLDR {

    struct Record: Sendable {

        let months: InlineArray<6, Int>

        let days: InlineArray<8, Int>

        let eras: InlineArray<3, Int>

        let dates: Int

        let numbers: Int

        let skeletons: Int

        let intervals: Int

        let currency: Int

        let direction: Unicode.CLDR.Direction
    }
}

extension Unicode.CLDR.Record {

    init(row: Int) {
        let start = row * 23
        self.init(
            months: InlineArray { Self.rows[start + $0] },
            days: InlineArray { Self.rows[start + 6 + $0] },
            eras: InlineArray { Self.rows[start + 14 + $0] },
            dates: Self.rows[start + 17],
            numbers: Self.rows[start + 18],
            skeletons: Self.rows[start + 19],
            intervals: Self.rows[start + 20],
            currency: Self.rows[start + 21],
            direction: Self.rows[start + 22] == 0 ? .leftToRight : .rightToLeft
        )
    }

    static var root: Unicode.CLDR.Record { Unicode.CLDR.Record(row: 0) }

    static func table(_ key: String) -> Unicode.CLDR.Record? {
        row(key).map(Unicode.CLDR.Record.init(row:))
    }
}

extension Unicode.CLDR.Record {

    func months(_ width: Unicode.CLDR.Months.Width, _ context: Unicode.CLDR.Context) -> Unicode.CLDR.Months {
        let offset: Int =
            switch width {
            case .abbreviated: 0
            case .narrow: 1
            case .wide: 2
            }
        let base = context == .format ? 0 : 3
        return Unicode.CLDR.Months(names: Self.names[months[base + offset]])
    }

    func days(_ width: Unicode.CLDR.Days.Width, _ context: Unicode.CLDR.Context) -> Unicode.CLDR.Days {
        let offset: Int =
            switch width {
            case .abbreviated: 0
            case .narrow: 1
            case .short: 2
            case .wide: 3
            }
        let base = context == .format ? 0 : 4
        return Unicode.CLDR.Days(names: Self.names[days[base + offset]])
    }

    func eras(_ width: Unicode.CLDR.Months.Width) -> [String] {
        switch width {
        case .abbreviated: Self.names[eras[0]]
        case .wide: Self.names[eras[1]]
        case .narrow: Self.names[eras[2]]
        }
    }

    func date(_ style: Unicode.CLDR.Date.Style) -> Unicode.CLDR.Date.Pattern {
        let patterns = Self.dates[dates]
        return switch style {
        case .full: patterns[0]
        case .long: patterns[1]
        case .medium: patterns[2]
        case .short: patterns[3]
        }
    }

    var number: Unicode.CLDR.Number.Data {
        Self.numbers[numbers]
    }
}

extension Unicode.CLDR.Record {

    func skeleton(_ skeleton: Unicode.CLDR.Date.Skeleton) -> Unicode.CLDR.Date.Pattern? {
        Self.entries(Self.skeletons[skeletons])[skeleton.text].flatMap(Self.pattern)
    }

    func interval(_ skeleton: Unicode.CLDR.Date.Skeleton, difference: Unicode.CLDR.Date.Skeleton.Difference) -> Unicode.CLDR.Date.Pattern? {
        Self.entries(Self.intervals[intervals])[skeleton.text + "/" + difference.rawValue].flatMap(Self.pattern)
    }

    var intervalFallback: String {
        guard let fallback = Self.entries(Self.intervals[intervals])["~"] else {
            return "{0} – {1}"
        }
        return fallback
    }

    var currencyData: Unicode.CLDR.Currency.Data {
        let lines = Self.currencies[currency].split(separator: "\n", omittingEmptySubsequences: false)
        var symbols: [String: String] = [:]
        for line in lines.dropFirst() {
            if let equals = line.firstIndex(of: "=") {
                symbols[String(line[..<equals])] = String(line[line.index(after: equals)...])
            }
        }
        let pattern: Unicode.CLDR.Number.Pattern
        do throws(Unicode.CLDR.Number.Pattern.Error) {
            pattern = try Unicode.CLDR.Number.Pattern(lines[0])
        } catch {
            pattern = number.pattern
        }
        return Unicode.CLDR.Currency.Data(pattern: pattern, symbols: symbols)
    }

    static func pattern(_ text: String) -> Unicode.CLDR.Date.Pattern? {
        do throws(Unicode.CLDR.Date.Pattern.Error) {
            return try Unicode.CLDR.Date.Pattern(text)
        } catch {
            return nil
        }
    }

    static func entries(_ encoded: String) -> [String: String] {
        var result: [String: String] = [:]
        for line in encoded.split(separator: "\n") {
            if let equals = line.firstIndex(of: "=") {
                result[String(line[..<equals])] = String(line[line.index(after: equals)...])
            }
        }
        return result
    }
}
