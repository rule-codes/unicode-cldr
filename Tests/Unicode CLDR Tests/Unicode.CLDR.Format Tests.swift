import ISO_4217
import ISO_8601_1
import Testing
import Unicode_CLDR

enum `Unicode.CLDR.Format Tests` {}

extension `Unicode.CLDR.Format Tests` {
    @Suite struct Interval {}
    @Suite struct Skeleton {}
    @Suite struct Currency {}
}

extension `Unicode.CLDR.Format Tests` {

    static func date(_ year: Int, _ month: Int, _ day: Int) throws -> ISO.`8601`.`1`.CalendarDate {
        try ISO.`8601`.`1`.CalendarDate(year: year, month: month, day: day)
    }
}

extension `Unicode.CLDR.Format Tests`.Interval {

    @Test
    func `an interval within a month, a year and across years follows CLDR in Dutch`() throws {
        let nl = IETF.BCP.`47`.Tag.nl
        let within = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3).formatted(through: `Unicode.CLDR.Format Tests`.date(2027, 5, 9), skeleton: .yMMMd, in: nl)
        #expect(within == "3–9 mei 2027")
        let months = try `Unicode.CLDR.Format Tests`.date(2027, 4, 30).formatted(through: `Unicode.CLDR.Format Tests`.date(2027, 5, 9), skeleton: .yMMMd, in: nl)
        #expect(months == "30 apr\u{2009}–\u{2009}9 mei 2027")
        let years = try `Unicode.CLDR.Format Tests`.date(2027, 12, 28).formatted(through: `Unicode.CLDR.Format Tests`.date(2028, 1, 3), skeleton: .yMMMd, in: nl)
        #expect(years == "28 dec 2027\u{2009}–\u{2009}3 jan 2028")
    }

    @Test
    func `an interval follows CLDR in English`() throws {
        let en = IETF.BCP.`47`.Tag.en
        let within = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3).formatted(through: `Unicode.CLDR.Format Tests`.date(2027, 5, 9), skeleton: .yMMMd, in: en)
        #expect(within == "May 3\u{2009}–\u{2009}9, 2027")
        let months = try `Unicode.CLDR.Format Tests`.date(2027, 4, 30).formatted(through: `Unicode.CLDR.Format Tests`.date(2027, 5, 9), skeleton: .yMMMd, in: en)
        #expect(months == "Apr 30\u{2009}–\u{2009}May 9, 2027")
        let years = try `Unicode.CLDR.Format Tests`.date(2027, 12, 28).formatted(through: `Unicode.CLDR.Format Tests`.date(2028, 1, 3), skeleton: .yMMMd, in: en)
        #expect(years == "Dec 28, 2027\u{2009}–\u{2009}Jan 3, 2028")
    }

    @Test
    func `a skeleton without interval patterns joins both dates by the fallback`() throws {
        let start = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        let end = try `Unicode.CLDR.Format Tests`.date(2027, 5, 9)
        let first = try #require(start.formatted(skeleton: "Ed", in: .en))
        let last = try #require(end.formatted(skeleton: "Ed", in: .en))
        #expect(start.formatted(through: end, skeleton: "Ed", in: .en) == "\(first)\u{2009}–\u{2009}\(last)")
    }

    @Test
    func `two equal dates give one date`() throws {
        let date = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        #expect(date.formatted(through: date, skeleton: .yMMMd, in: .nl) == "3 mei 2027")
    }
}

extension `Unicode.CLDR.Format Tests`.Skeleton {

    @Test
    func `a skeleton takes the locale's pattern`() throws {
        let date = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        #expect(date.formatted(skeleton: .yMMMM, in: .nl) == "mei 2027")
        #expect(date.formatted(skeleton: .yMMMM, in: .en) == "May 2027")
        #expect(date.formatted(skeleton: .yMMMMd, in: .nl) == "3 mei 2027")
        #expect(date.formatted(skeleton: .yMMMMd, in: .en) == "May 3, 2027")
        #expect(Unicode.CLDR.dateFormat(skeleton: .yMMMM, in: .nl)?.text == "MMMM y")
    }

    @Test
    func `a skeleton the locale does not hold gives nothing`() throws {
        #expect(try `Unicode.CLDR.Format Tests`.date(2027, 5, 3).formatted(skeleton: "yyyyQQQ", in: .nl) == nil)
    }
}

extension `Unicode.CLDR.Format Tests`.Currency {

    @Test
    func `a currency the locale names no symbol for shows its code`() throws {
        let franc = try ISO.`4217`.Code("CHF")
        #expect(Unicode.CLDR.currencySymbol(franc, in: .en) == "CHF")
    }

    @Test
    func `an amount takes the locale's currency pattern and symbol`() throws {
        let euro = try ISO.`4217`.Code("EUR")
        let fixed = Unicode.CLDR.Number.Format(minimumFractionDigits: 2, maximumFractionDigits: 2, trailingZeros: .stripIfInteger)
        #expect(try Unicode.CLDR.Number.Decimal("1234").formatted(currency: euro, fixed, in: .nl) == "€\u{A0}1.234")
        #expect(try Unicode.CLDR.Number.Decimal("1234.5").formatted(currency: euro, fixed, in: .nl) == "€\u{A0}1.234,50")
        #expect(try Unicode.CLDR.Number.Decimal("1234.5").formatted(currency: euro, in: .en) == "€1,234.50")
        #expect(try Unicode.CLDR.Number.Decimal("-1234.5").formatted(currency: euro, in: .nl) == "€\u{A0}-1.234,50")
        #expect(try Unicode.CLDR.Number.Decimal("1234.5").formatted(currency: ISO.`4217`.Code("USD"), in: .en) == "$1,234.50")
        #expect(try Unicode.CLDR.Number.Decimal("1234.5").formatted(currency: ISO.`4217`.Code("USD"), in: .nl) == "US$\u{A0}1.234,50")
    }

    @Test
    func `a currency without a symbol shows its code, apart from the digits`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("1").formatted(currency: ISO.`4217`.Code("XTS"), in: .en) == "XTS\u{A0}1.00")
        #expect(Unicode.CLDR.currencySymbol(try ISO.`4217`.Code("EUR"), in: .nl) == "€")
    }
}

extension `Unicode.CLDR.Format Tests`.Interval {

    @Test
    func `a skeleton the locale does not hold gives no interval`() throws {
        let start = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        let end = try `Unicode.CLDR.Format Tests`.date(2027, 5, 9)
        #expect(start.formatted(through: end, skeleton: "yyyyQQQ", in: .nl) == nil)
    }

    @Test
    func `an interval pattern that repeats no field is not split and both dates are written in full`() throws {
        let start = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        let end = try `Unicode.CLDR.Format Tests`.date(2027, 6, 9)
        let persian = try IETF.BCP.`47`.Tag("fa")
        let first = try #require(start.formatted(skeleton: "GyMMM", in: persian))
        let last = try #require(end.formatted(skeleton: "GyMMM", in: persian))
        #expect(start.formatted(through: end, skeleton: "GyMMM", in: persian) == "\(first) تا \(last)")
    }
}

extension `Unicode.CLDR.Format Tests`.Skeleton {

    @Test
    func `a full month takes the place of a short one, and a numbered month stays`() throws {
        let date = try `Unicode.CLDR.Format Tests`.date(2027, 5, 3)
        #expect(date.formatted(skeleton: .MMMM, in: .en) == "May")
        #expect(Unicode.CLDR.dateFormat(skeleton: .MMMM, in: .en)?.text == "LLLL")
        #expect(date.formatted(skeleton: .MMMM, in: .ja) == "5月")
    }
}

extension `Unicode.CLDR.Format Tests`.Currency {

    @Test
    func `every generated currency pattern is the parse of its text`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let pattern = Unicode.CLDR.currencyPattern(in: try IETF.BCP.`47`.Tag(identifier))
            #expect(try Unicode.CLDR.Number.Pattern(pattern.text) == pattern)
            #expect(pattern.positive.prefix.contains(.currency) || pattern.positive.suffix.contains(.currency))
        }
    }

    @Test
    func `the first and the last symbol of a locale's list are found`() throws {
        #expect(Unicode.CLDR.currencySymbol(try ISO.`4217`.Code("AUD"), in: .en) == "A$")
        #expect(Unicode.CLDR.currencySymbol(try ISO.`4217`.Code("ZAR"), in: try IETF.BCP.`47`.Tag("zu")) == "R")
    }
}
