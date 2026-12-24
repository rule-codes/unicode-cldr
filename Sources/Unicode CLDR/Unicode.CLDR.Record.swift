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

        let times: Int

        let joints: Int

        let clocks: Int

        let periods: Int

        let periodRules: Int

        let zones: Int
    }
}

extension Unicode.CLDR.Record {

    init(row: Int) {
        let start = row * 29
        self.init(
            months: InlineArray { Self.rows[start + $0] },
            days: InlineArray { Self.rows[start + 6 + $0] },
            eras: InlineArray { Self.rows[start + 14 + $0] },
            dates: Self.rows[start + 17],
            numbers: Self.rows[start + 18],
            skeletons: Self.rows[start + 19],
            intervals: Self.rows[start + 20],
            currency: Self.rows[start + 21],
            direction: Self.rows[start + 22] == 0 ? .leftToRight : .rightToLeft,
            times: Self.rows[start + 23],
            joints: Self.rows[start + 24],
            clocks: Self.rows[start + 25],
            periods: Self.rows[start + 26],
            periodRules: Self.rows[start + 27],
            zones: Self.rows[start + 28]
        )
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
        Self.dates[dates][style.row]
    }

    var number: Unicode.CLDR.Number.Data {
        Self.numbers[numbers]
    }
}

extension Unicode.CLDR.Record {

    func skeleton(_ skeleton: Unicode.CLDR.Date.Skeleton) -> Unicode.CLDR.Date.Pattern? {
        let entries = Self.entries(Self.skeletons[skeletons])
        if let text = entries[skeleton.text] {
            return Self.pattern(text)
        }
        guard skeleton == .MMMM, let month: Unicode.CLDR.Date.Pattern = entries["MMM"].flatMap(Self.pattern) else {
            return nil
        }
        return Unicode.CLDR.Pattern(
            elements: month.elements.map { if case .field(let field, 3) = $0 { .field(field, 4) } else { $0 } }
        )
    }

    func interval(_ skeleton: Unicode.CLDR.Date.Skeleton, difference: Unicode.CLDR.Date.Difference) -> Unicode.CLDR.Date.Pattern? {
        Self.entries(Self.intervals[intervals])[skeleton.text + "/" + difference.rawValue].flatMap(Self.pattern)
    }

    var intervalFallback: String {
        guard let fallback = Self.entries(Self.intervals[intervals])["~"] else {
            return "{0} – {1}"
        }
        return fallback
    }

    var currencyPattern: Unicode.CLDR.Number.Pattern {
        let line = Self.currencies[currency].prefix { $0 != "\n" }
        do throws(Unicode.CLDR.Number.Pattern.Error) {
            return try Unicode.CLDR.Number.Pattern(line)
        } catch {
            return number.pattern
        }
    }

    func currencySymbol(_ code: String) -> String? {
        var rest = Self.currencies[currency].drop { $0 != "\n" }.dropFirst()
        while !rest.isEmpty {
            let line = rest.prefix { $0 != "\n" }
            rest = rest[line.endIndex...].dropFirst()
            if let equals = line.firstIndex(of: "="), line[..<equals] == code {
                return String(line[line.index(after: equals)...])
            }
        }
        return nil
    }

    static func pattern<Field: Unicode.CLDR.Field>(_ text: String) -> Unicode.CLDR.Pattern<Field>? {
        do throws(Unicode.CLDR.Pattern<Field>.Error) {
            return try Unicode.CLDR.Pattern<Field>(text)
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
