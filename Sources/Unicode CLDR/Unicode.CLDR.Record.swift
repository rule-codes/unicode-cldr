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

    static func row<Row>(_ number: Int, of table: [Row]) -> Row {
        table[number]
    }
}

extension Unicode.CLDR.Record {

    func months(_ width: Unicode.CLDR.Months.Width, _ context: Unicode.CLDR.Context) -> Unicode.CLDR.Months {
        let number =
            switch (context, width) {
            case (.format, .abbreviated): months[0]
            case (.format, .narrow): months[1]
            case (.format, .wide): months[2]
            case (.standAlone, .abbreviated): months[3]
            case (.standAlone, .narrow): months[4]
            case (.standAlone, .wide): months[5]
            }
        return Unicode.CLDR.Months(names: Self.row(number, of: Self.months))
    }

    func days(_ width: Unicode.CLDR.Days.Width, _ context: Unicode.CLDR.Context) -> Unicode.CLDR.Days {
        let number =
            switch (context, width) {
            case (.format, .abbreviated): days[0]
            case (.format, .narrow): days[1]
            case (.format, .short): days[2]
            case (.format, .wide): days[3]
            case (.standAlone, .abbreviated): days[4]
            case (.standAlone, .narrow): days[5]
            case (.standAlone, .short): days[6]
            case (.standAlone, .wide): days[7]
            }
        return Unicode.CLDR.Days(names: Self.row(number, of: Self.days))
    }

    func era(_ width: Unicode.CLDR.Months.Width, ofYear year: Int) -> String {
        let number =
            switch width {
            case .abbreviated: eras[0]
            case .wide: eras[1]
            case .narrow: eras[2]
            }
        let names = Self.row(number, of: Self.eras)
        return year >= 1 ? names[1] : names[0]
    }

    func date(_ style: Unicode.CLDR.Date.Style) -> Unicode.CLDR.Date.Pattern {
        Self.row(dates, of: Self.dates)[style]
    }

    func time(_ style: Unicode.CLDR.Time.Style) -> Unicode.CLDR.Time.Pattern {
        Self.row(times, of: Self.times)[style]
    }

    var number: Unicode.CLDR.Number.Data {
        Self.row(numbers, of: Self.numbers)
    }
}

extension Unicode.CLDR.Record {

    func skeleton(_ skeleton: Unicode.CLDR.Date.Skeleton) -> Unicode.CLDR.Date.Pattern? {
        let entries = Self.entries(Self.row(skeletons, of: Self.skeletons))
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
        Self.entries(Self.row(intervals, of: Self.intervals))[skeleton.text + "/" + difference.rawValue].flatMap(Self.pattern)
    }

    var intervalFallback: String {
        Self.entries(Self.row(intervals, of: Self.intervals))["~", default: "{0} – {1}"]
    }

    var currencyPattern: Unicode.CLDR.Number.Pattern {
        Self.row(currency, of: Self.currencies).pattern
    }

    func currencySymbol(_ code: String) -> String? {
        var rest = Substring(Self.row(currency, of: Self.currencies).symbols)
        while !rest.isEmpty {
            var symbol = rest.removeField(before: "\n")
            if symbol.removeField(before: "=") == code {
                return String(symbol)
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
        var rest = Substring(encoded)
        while !rest.isEmpty {
            var value = rest.removeField(before: "\n")
            let key = value.removeField(before: "=")
            result[String(key)] = String(value)
        }
        return result
    }
}
