import ISO_4217
import Testing
import Unicode_CLDR

enum `Unicode.CLDR.Number Tests` {}

extension `Unicode.CLDR.Number Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.Number Tests`.Test.Unit {

    @Test
    func `numbers take the locale's symbols and pattern`() throws {
        #expect(1234.5.formatted(.decimal, in: .en) == "1,234.5")
        #expect(1_234_567.formatted(.decimal, in: .de) == "1.234.567")
        #expect(1_234_567.formatted(.decimal, in: .fr) == "1\u{202F}234\u{202F}567")
        #expect(1234567.89.formatted(.decimal, in: .hi) == "12,34,567.89")
        #expect(Unicode.CLDR.symbols(in: .nl).decimal == ",")
        #expect(Unicode.CLDR.symbols(in: .nl).group == ".")
        #expect(Unicode.CLDR.decimalPattern(in: .nl).text == "#,##0.###")
        #expect(Unicode.CLDR.decimalPattern(in: .hi).grouping == Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2))
    }

    @Test
    func `minimum grouping digits hold back the first separator`() {
        #expect(Unicode.CLDR.minimumGroupingDigits(in: .es) == 2)
        #expect(1234.formatted(.decimal, in: .es) == "1234")
        #expect(12345.formatted(.decimal, in: .es) == "12.345")
        #expect(1234.formatted(Unicode.CLDR.Number.Format(grouping: .always), in: .es) == "1.234")
        #expect(1234.formatted(Unicode.CLDR.Number.Format(grouping: .min2), in: .nl) == "1234")
        #expect(1234.formatted(Unicode.CLDR.Number.Format(grouping: .never), in: .nl) == "1234")
    }

    @Test
    func `a format rounds a decimal to the locale's pattern`() throws {
        let decimal = try Unicode.CLDR.Number.Decimal("1.0015")
        #expect(decimal.rounded(.decimal, in: .en) == (try Unicode.CLDR.Number.Decimal("1.002")))
    }

    @Test
    func `an exponent of several digits takes no leading zero`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("1e10").formatted(.decimal, in: .en) == "10,000,000,000")
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.leadingZero) {
            try Unicode.CLDR.Number.Decimal("1e05")
        }
    }

    @Test
    func `a shown plus sign takes the place of the minus in a negative subpattern`() throws {
        let franc = try ISO.`4217`.Code("CHF")
        let amount = try Unicode.CLDR.Number.Decimal("5")
        let tag = try IETF.BCP.`47`.Tag("de-CH")
        let negative = try Unicode.CLDR.Number.Decimal("-5")
        let always = Unicode.CLDR.Number.Format(sign: .always)
        #expect(Unicode.CLDR.currencyPattern(in: tag).negative != nil)
        #expect(amount.formatted(currency: franc, always, in: tag) == negative.formatted(currency: franc, in: tag).replacing("-", with: "+"))
    }

    @Test
    func `a currency after the number is spaced from its digits`() throws {
        let code = try ISO.`4217`.Code("EUR")
        let text = try Unicode.CLDR.Number.Decimal("5").formatted(currency: code, in: .de)
        #expect(text == "5,00\u{A0}€")
    }

    @Test
    func `the decimal pattern rounds half to even at three fraction digits`() throws {
        #expect(1.0005.formatted(.decimal, in: .en) == "1")
        #expect(1.0015.formatted(.decimal, in: .en) == "1.002")
        #expect(try Unicode.CLDR.Number.Decimal("1.0025").formatted(.decimal, in: .en) == "1.002")
        #expect(try Unicode.CLDR.Number.Decimal("1.00251").formatted(.decimal, in: .en) == "1.003")
        #expect(try Unicode.CLDR.Number.Decimal("0.9999").formatted(.decimal, in: .en) == "1")
        #expect(try Unicode.CLDR.Number.Decimal("1.50").formatted(.decimal, in: .en) == "1.5")
    }

    @Test
    func `fraction and significant digits override the pattern`() throws {
        let two = Unicode.CLDR.Number.Format(minimumFractionDigits: 2)
        #expect(1.formatted(two, in: .nl) == "1,00")
        #expect(1.234.formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: 1), in: .nl) == "1,2")
        #expect(1234.567.formatted(Unicode.CLDR.Number.Format(maximumSignificantDigits: 2), in: .en) == "1,200")
        #expect(0.0001234.formatted(Unicode.CLDR.Number.Format(maximumSignificantDigits: 2), in: .en) == "0.00012")
        #expect(1.formatted(Unicode.CLDR.Number.Format(minimumSignificantDigits: 3), in: .en) == "1.00")
        #expect(7.formatted(Unicode.CLDR.Number.Format(minimumIntegerDigits: 3), in: .en) == "007")
    }

    @Test(arguments: [
        (Unicode.CLDR.Number.Format.Rounding.ceil, "3", "-2"),
        (.floor, "2", "-3"),
        (.expand, "3", "-3"),
        (.trunc, "2", "-2"),
        (.halfCeil, "3", "-2"),
        (.halfFloor, "2", "-3"),
        (.halfExpand, "3", "-3"),
        (.halfTrunc, "2", "-2"),
        (.halfEven, "2", "-2"),
    ])
    func `rounding modes decide a tie and a remainder`(rounding: Unicode.CLDR.Number.Format.Rounding, positive: String, negative: String) throws {
        let format = Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: rounding)
        #expect(try Unicode.CLDR.Number.Decimal("2.5").formatted(format, in: .en) == positive)
        #expect(try Unicode.CLDR.Number.Decimal("-2.5").formatted(format, in: .en) == negative)
    }

    @Test
    func `directed modes round any remainder`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("2.01").formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: .ceil), in: .en) == "3")
        #expect(try Unicode.CLDR.Number.Decimal("2.99").formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: .trunc), in: .en) == "2")
        #expect(try Unicode.CLDR.Number.Decimal("2.51").formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: .halfTrunc), in: .en) == "3")
    }

    @Test
    func `an increment rounds to its multiples at the last fraction digit`() throws {
        let fives = Unicode.CLDR.Number.Format(minimumFractionDigits: 2, maximumFractionDigits: 2, rounding: .halfExpand, increment: 5)
        #expect(try Unicode.CLDR.Number.Decimal("1.23").formatted(fives, in: .en) == "1.25")
        #expect(try Unicode.CLDR.Number.Decimal("1.22").formatted(fives, in: .en) == "1.20")
        #expect(try Unicode.CLDR.Number.Decimal("1.98").formatted(fives, in: .en) == "2.00")
        let quarters = Unicode.CLDR.Number.Format(minimumFractionDigits: 2, maximumFractionDigits: 2, rounding: .halfEven, increment: 25)
        #expect(try Unicode.CLDR.Number.Decimal("1.375").formatted(quarters, in: .en) == "1.50")
        #expect(try Unicode.CLDR.Number.Decimal("1.125").formatted(quarters, in: .en) == "1.00")
    }

    @Test
    func `rounding priority picks the more or the less precise result`() throws {
        let value = try Unicode.CLDR.Number.Decimal("1.23456")
        let more = Unicode.CLDR.Number.Format(maximumFractionDigits: 3, maximumSignificantDigits: 2, priority: .morePrecision)
        let less = Unicode.CLDR.Number.Format(maximumFractionDigits: 3, maximumSignificantDigits: 2, priority: .lessPrecision)
        #expect(value.formatted(more, in: .en) == "1.235")
        #expect(value.formatted(less, in: .en) == "1.2")
        #expect(value.formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: 3, maximumSignificantDigits: 2), in: .en) == "1.2")
    }

    @Test
    func `trailing zeros of an integer can be stripped`() {
        let format = Unicode.CLDR.Number.Format(minimumFractionDigits: 2, trailingZeros: .stripIfInteger)
        #expect(1.formatted(format, in: .en) == "1")
        #expect(1.5.formatted(format, in: .en) == "1.50")
    }

    @Test
    func `parts name each piece of the formatted number`() throws {
        #expect(
            try Unicode.CLDR.Number.Decimal("-1234.5").formattedParts(.decimal, in: .en) == [
                .minusSign("-"), .integer("1"), .group(","), .integer("234"), .decimal("."), .fraction("5"),
            ]
        )
        #expect(42.0.formattedParts(.decimal, in: .en) == [.integer("42")])
        #expect((-Double.infinity).formattedParts(.decimal, in: .en) == [.minusSign("-"), .infinity("∞")])
        #expect(Double.nan.formattedParts(.decimal, in: .en) == [.nan("NaN")])
        let parts = try Unicode.CLDR.Number.Decimal("-1234.5").formattedParts(.decimal, in: .nl)
        #expect(parts.map(\.text).joined() == (try Unicode.CLDR.Number.Decimal("-1234.5")).formatted(.decimal, in: .nl))
    }

    @Test
    func `the sign follows the sign display`() {
        #expect((-5).formatted(.decimal, in: .en) == "-5")
        #expect(5.formatted(Unicode.CLDR.Number.Format(sign: .always), in: .en) == "+5")
        #expect(0.formatted(Unicode.CLDR.Number.Format(sign: .exceptZero), in: .en) == "0")
        #expect((-5).formatted(Unicode.CLDR.Number.Format(sign: .exceptZero), in: .en) == "-5")
        #expect((-0.0001).formatted(Unicode.CLDR.Number.Format(sign: .negative), in: .en) == "0")
        #expect((-5).formatted(Unicode.CLDR.Number.Format(sign: .never), in: .en) == "5")
        #expect((-5).formatted(.decimal, in: .fa) == "\u{200E}−۵")
    }

    @Test
    func `the locale's default numbering system supplies the digits`() throws {
        #expect(1234.formatted(.decimal, in: try IETF.BCP.`47`.Tag("bn")) == "১,২৩৪")
        #expect(1234.formatted(.decimal, in: try IETF.BCP.`47`.Tag("mr")) == "१,२३४")
    }

    @Test
    func `every generated pattern is the parse of its text`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let pattern = Unicode.CLDR.decimalPattern(in: try IETF.BCP.`47`.Tag(identifier))
            #expect(try Unicode.CLDR.Number.Pattern(pattern.text) == pattern)
        }
    }

    @Test
    func `patterns read affixes and a negative subpattern`() throws {
        let pattern = try Unicode.CLDR.Number.Pattern("'#'#,##0.00;(#,##0.00)")
        #expect(pattern.positive == Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("#")], suffix: []))
        #expect(pattern.negative == Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("(")], suffix: [.text(")")]))
        #expect(pattern.minimumFractionDigits == 2)
        #expect(pattern.maximumFractionDigits == 2)
        #expect(pattern.grouping == Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3))
    }
}

extension `Unicode.CLDR.Number Tests`.Test.Unit {

    @Test
    func `decimals of one value hash alike, however they were made`() throws {
        let long = "123456789012345678901234567890123456789012345678"
        let decimals: Set<Unicode.CLDR.Number.Decimal> = [
            .init(42), try .init("42"), try .init("-42"), try .init(long), try .init(long),
        ]
        #expect(decimals.count == 3)
    }

    @Test(arguments: [
        ("41", "1", "42"),
        ("52", "-10", "42"),
        ("1.5", "1", "2.5"),
        ("-0.25", "1", "0.75"),
        ("0.5", "-0.5", "0.0"),
        ("-1.5", "-1", "-2.5"),
        ("999.99", "0.01", "1000.00"),
        ("1e3", "1", "1001"),
    ])
    func `decimals add exactly and keep the longer fraction`(left: String, right: String, sum: String) throws {
        let result = try Unicode.CLDR.Number.Decimal(left).adding(try Unicode.CLDR.Number.Decimal(right))
        #expect(result.description == sum)
        #expect(!(result.isZero && result.isNegative))
    }

    @Test
    func `an integer adds to a decimal`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("41.5").adding(1).description == "42.5")
        #expect(try Unicode.CLDR.Number.Decimal("1").adding(-3).description == "-2")
    }
}

extension `Unicode.CLDR.Number Tests`.Test.`Edge Case` {

    @Test
    func `doubles round trip through their shortest form`() {
        #expect(0.1.formatted(.decimal, in: .en) == "0.1")
        #expect(1e21.formatted(.decimal, in: .en) == "1,000,000,000,000,000,000,000")
        #expect(1e-7.formatted(.decimal, in: .en) == "0")
        #expect((-0.0).formatted(.decimal, in: .en) == "-0")
    }

    @Test
    func `infinity and NaN take the locale's symbols`() {
        #expect(Double.infinity.formatted(.decimal, in: .en) == "∞")
        #expect((-Double.infinity).formatted(.decimal, in: .en) == "-∞")
        #expect(Double.nan.formatted(.decimal, in: .en) == "NaN")
        #expect(Double.nan.formatted(.decimal, in: .ar) == "ليس\u{A0}رقمًا")
    }

    @Test
    func `decimal text follows the MessageFormat number literal`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("-12.50e3").description == "-12500")
        #expect(try Unicode.CLDR.Number.Decimal("0.00").description == "0.00")
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.leadingZero) { try Unicode.CLDR.Number.Decimal("01") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal("1.") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal(".5") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.unexpected(" ")) { try Unicode.CLDR.Number.Decimal("1 ") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal("1e") }
    }

    @Test
    func `patterns outside the decimal subset are refused`() {
        #expect(throws: Unicode.CLDR.Number.Pattern.Error.unsupported("%")) { try Unicode.CLDR.Number.Pattern("#,##0%") }
        #expect(throws: Unicode.CLDR.Number.Pattern.Error.unsupported("¤")) { try Unicode.CLDR.Number.Pattern("¤¤#,##0.00") }
        #expect(throws: Unicode.CLDR.Number.Pattern.Error.misplacedDigit) { try Unicode.CLDR.Number.Pattern("0#") }
        #expect(throws: Unicode.CLDR.Number.Pattern.Error.missingDigits) { try Unicode.CLDR.Number.Pattern("abc") }
        #expect(throws: Unicode.CLDR.Number.Pattern.Error.unterminatedQuote) { try Unicode.CLDR.Number.Pattern("'a#") }
    }
}

extension `Unicode.CLDR.Number Tests`.Test.`Edge Case` {

    @Test
    func `digits past the inline store are kept`() throws {
        let text = "1234567890123456789012345678.000000000000000000000001"
        let value = try Unicode.CLDR.Number.Decimal(text)
        #expect(value.description == text)
        #expect(value.adding(value).description == "2469135780246913578024691356.000000000000000000000002")
        #expect(value == value)
        #expect(value != value.adding(1))
    }
}

extension `Unicode.CLDR.Number Tests`.Test.`Edge Case` {

    @Test
    func `a limit past every digit of the number leaves it as it is`() throws {
        let value = try Unicode.CLDR.Number.Decimal("12.5")
        #expect(value.formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: .max), in: .en) == "12.5")
        #expect(value.formatted(Unicode.CLDR.Number.Format(maximumSignificantDigits: .max), in: .en) == "12.5")
        #expect(try Unicode.CLDR.Number.Decimal("0.001").formatted(Unicode.CLDR.Number.Format(maximumSignificantDigits: .max), in: .en) == "0.001")
        #expect(
            value.formatted(Unicode.CLDR.Number.Format(maximumFractionDigits: .max, maximumSignificantDigits: 2, priority: .morePrecision), in: .en)
                == "12.5"
        )
    }

    @Test
    func `an increment of nineteen digits rounds to its multiples`() throws {
        let format = Unicode.CLDR.Number.Format(maximumFractionDigits: 0, increment: 5_000_000_000_000_000_000)
        #expect(try Unicode.CLDR.Number.Decimal("12345678901234567890123").rounded(format, in: .en).description == "12345000000000000000000")
        let largest = Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: .ceil, increment: .max)
        #expect(1.formatted(largest, in: .en) == UInt.max.formatted(.decimal, in: .en))
    }

    @Test
    func `the largest exponent is read and the next is refused`() throws {
        let digits = try Unicode.CLDR.Number.Decimal("1e999999").integerDigits
        #expect(digits.count == 1_000_000)
        #expect(digits.first == 1)
        #expect(digits.last == 0)
        #expect(try Unicode.CLDR.Number.Decimal("1e-999999").fractionDigits.count == 999_999)
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.exponentOutOfRange) { try Unicode.CLDR.Number.Decimal("1e1000000") }
    }

    @Test
    func `a refused character is named`() {
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.unexpected("x")) { try Unicode.CLDR.Number.Decimal("1.5xy") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.unexpected("é")) { try Unicode.CLDR.Number.Decimal("1é") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal("-") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal("/") }
        #expect(throws: Unicode.CLDR.Number.Decimal.Error.missingDigits) { try Unicode.CLDR.Number.Decimal(":") }
    }

    @Test
    func `a signed exponent moves the decimal point`() throws {
        #expect(try Unicode.CLDR.Number.Decimal("15E+1").description == "150")
        #expect(try Unicode.CLDR.Number.Decimal("15e-3").description == "0.015")
        #expect(try Unicode.CLDR.Number.Decimal("0.05e1").description == "0.5")
    }

    @Test
    func `a carry runs through more digits than the inline store holds`() throws {
        let up = Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: .ceil)
        for count in [23, 24, 25, 30, 60] {
            let nines = String(repeating: "9", count: count)
            let sum = "1" + String(repeating: "0", count: count)
            #expect(try Unicode.CLDR.Number.Decimal(nines).adding(1).description == sum)
            #expect(try Unicode.CLDR.Number.Decimal(nines + ".1").rounded(up, in: .en).description == sum)
        }
    }

    @Test
    func `an integer wider than the inline store keeps the order of its digits`() {
        #expect(Unicode.CLDR.Number.Decimal(UInt128.max).description == UInt128.max.description)
        #expect(Unicode.CLDR.Number.Decimal(Int128.min).description == Int128.min.description)
        #expect(Unicode.CLDR.Number.Decimal(Int.min).description == Int.min.description)
        #expect(Unicode.CLDR.Number.Decimal(0).description == "0")
    }

    @Test(arguments: ["120", "123456789012345678901234", "1234567890123456789012345", "12345678901234567890123456"])
    func `equal decimals are one element of a set and one other digit makes two`(text: String) throws {
        let value = try Unicode.CLDR.Number.Decimal(text)
        #expect(Set([value, try Unicode.CLDR.Number.Decimal(text)]).count == 1)
        #expect(Set([value, value.adding(1), try Unicode.CLDR.Number.Decimal("9" + text.dropFirst())]).count == 3)
        #expect(value != (try Unicode.CLDR.Number.Decimal(text + "0")))
    }
}

extension `Unicode.CLDR.Number Tests` {

    static func quotient(_ value: Int, _ step: Int, _ mode: Unicode.CLDR.Number.Format.Rounding) -> Int {
        let low = (value - ((value % step) + step) % step) / step
        let twice = 2 * (value - low * step)
        guard twice != 0 else {
            return low
        }
        let truncated = value / step
        let expanded = truncated + value.signum()
        let nearest: (Int) -> Int = { tie in twice == step ? tie : twice > step ? low + 1 : low }
        return switch mode {
        case .ceil: low + 1
        case .floor: low
        case .expand: expanded
        case .trunc: truncated
        case .halfCeil: nearest(low + 1)
        case .halfFloor: nearest(low)
        case .halfExpand: nearest(expanded)
        case .halfTrunc: nearest(truncated)
        case .halfEven: nearest(low.isMultiple(of: 2) ? low : low + 1)
        }
    }
}

extension `Unicode.CLDR.Number Tests`.Test.Unit {

    @Test(arguments: Unicode.CLDR.Number.Format.Rounding.allCases)
    func `every mode picks the multiple that integer arithmetic picks`(mode: Unicode.CLDR.Number.Format.Rounding) throws {
        for increment in [1, 2, 5, 7, 25] {
            let format = Unicode.CLDR.Number.Format(maximumFractionDigits: 0, rounding: mode, increment: Cardinal(UInt(increment)))
            for hundredths in stride(from: -10_050, through: 10_050, by: 25) {
                let sign = hundredths < 0 ? "-" : ""
                let fraction = hundredths.magnitude % 100
                let value = try Unicode.CLDR.Number.Decimal("\(sign)\(hundredths.magnitude / 100).\(fraction / 10)\(fraction % 10)")
                let expected = `Unicode.CLDR.Number Tests`.quotient(hundredths, 100 * increment, mode) * increment
                #expect(value.rounded(format, in: .en).integerDigits == Unicode.CLDR.Number.Decimal(expected).integerDigits)
            }
        }
    }

    @Test
    func `sums agree with integer arithmetic`() throws {
        for left in stride(from: -1_010, through: 1_010, by: 7) {
            for right in stride(from: -101, through: 101, by: 3) {
                let sum = Unicode.CLDR.Number.Decimal(left).adding(right)
                #expect(sum.description == (left + right).description)
            }
        }
        #expect(try Unicode.CLDR.Number.Decimal("100").adding(try Unicode.CLDR.Number.Decimal("-0.01")).description == "99.99")
        #expect(try Unicode.CLDR.Number.Decimal("-5.0").adding(5).description == "0.0")
    }

    @Test
    func `minimum digits pad with zeros and hold back the trimming`() throws {
        #expect(1.5.formatted(Unicode.CLDR.Number.Format(minimumFractionDigits: 3), in: .en) == "1.500")
        #expect(0.formatted(Unicode.CLDR.Number.Format(minimumFractionDigits: 2), in: .en) == "0.00")
        #expect(0.formatted(Unicode.CLDR.Number.Format(minimumSignificantDigits: 3), in: .en) == "0.00")
        #expect(1.5.formatted(Unicode.CLDR.Number.Format(minimumSignificantDigits: 4), in: .en) == "1.500")
        #expect(try Unicode.CLDR.Number.Decimal("1.5000").formatted(Unicode.CLDR.Number.Format(minimumSignificantDigits: 3), in: .en) == "1.50")
        #expect(try Unicode.CLDR.Number.Decimal("0.000").formatted(Unicode.CLDR.Number.Format(minimumFractionDigits: 1), in: .en) == "0.0")
        #expect(1200.formatted(Unicode.CLDR.Number.Format(minimumSignificantDigits: 1), in: .en) == "1,200")
    }

    @Test
    func `without minimum integer digits only a bare fraction loses its zero`() {
        let format = Unicode.CLDR.Number.Format(minimumIntegerDigits: 0)
        #expect(0.formatted(format, in: .en) == "0")
        #expect(0.5.formatted(format, in: .en) == ".5")
    }

    @Test
    func `every sign display writes the sign it promises`() {
        #expect((-5).formatted(Unicode.CLDR.Number.Format(sign: .always), in: .en) == "-5")
        #expect(5.formatted(Unicode.CLDR.Number.Format(sign: .exceptZero), in: .en) == "+5")
        #expect((-5).formatted(Unicode.CLDR.Number.Format(sign: .negative), in: .en) == "-5")
        #expect(5.formatted(Unicode.CLDR.Number.Format(sign: .negative), in: .en) == "5")
    }

    @Test(arguments: [
        ("en-CA", "USD", "US$5.00"),
        ("en-CA", "CHF", "CHF\u{A0}5.00"),
        ("bn", "CHF", "৫.০০\u{A0}CHF"),
        ("bn", "EUR", "৫.০০€"),
    ])
    func `a space parts a letter of the symbol from a digit beside it`(tag: String, code: String, text: String) throws {
        let currency = try ISO.`4217`.Code(code)
        #expect(try Unicode.CLDR.Number.Decimal("5").formatted(currency: currency, in: try IETF.BCP.`47`.Tag(tag)) == text)
    }

    @Test
    func `a currency without fraction digits is spaced from its integer`() throws {
        let format = Unicode.CLDR.Number.Format(minimumFractionDigits: 0, maximumFractionDigits: 0)
        let franc = try ISO.`4217`.Code("CHF")
        #expect(try Unicode.CLDR.Number.Decimal("5").formatted(currency: franc, format, in: try IETF.BCP.`47`.Tag("bn")) == "৫\u{A0}CHF")
    }

    @Test
    func `quotes and signs in a pattern are read as affixes`() throws {
        #expect(try Unicode.CLDR.Number.Pattern("''0").positive.prefix == [.text("'")])
        #expect(try Unicode.CLDR.Number.Pattern("'a''b'0").positive.prefix == [.text("a'b")])
        #expect(try Unicode.CLDR.Number.Pattern("x+0-").positive == Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("x"), .plusSign], suffix: [.minusSign]))
        #expect(try Unicode.CLDR.Number.Pattern("#,##,##0").grouping == Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2))
        #expect(try Unicode.CLDR.Number.Pattern("0,0").grouping == Unicode.CLDR.Number.Pattern.Grouping(primary: 1, secondary: 1))
        #expect(try Unicode.CLDR.Number.Pattern(".0").minimumIntegerDigits == 0)
    }

    @Test(arguments: [
        ("0;0;0", Unicode.CLDR.Number.Pattern.Error.unexpected(";")),
        ("0a#", .unexpected("#")),
        ("0.#0", .misplacedDigit),
        ("0,", .misplacedGrouping),
        ("#,,0", .misplacedGrouping),
    ])
    func `a malformed pattern names its fault`(text: String, error: Unicode.CLDR.Number.Pattern.Error) {
        #expect(throws: error) { try Unicode.CLDR.Number.Pattern(text) }
    }
}
