public import Cardinal

extension Unicode.CLDR.Plural {

    public struct Operands: Sendable, Hashable {

        public let integer: Cardinal

        public let fraction: Cardinal

        public let fractionDigitCount: Cardinal

        public let significantFraction: Cardinal

        public let significantFractionDigitCount: Cardinal

        public let exponent: Cardinal
    }
}

extension Unicode.CLDR.Plural.Operands {

    static let cap: UInt = UInt(truncatingIfNeeded: UInt.bitWidth > 32 ? 100_000_000_000_000_000 as UInt64 : 100_000_000)

    public init(_ decimal: Unicode.CLDR.Number.Decimal, exponent: Cardinal = .zero) {
        func number(_ count: Int, _ digit: (Int) -> UInt8) -> Cardinal {
            var value: UInt = 0
            var large = false
            for index in 0..<count {
                value = value * 10 + UInt(digit(index))
                if value >= Self.cap {
                    large = true
                    value %= Self.cap
                }
            }
            return Cardinal(large ? Self.cap + value : value)
        }
        let fractionCount = decimal.fractionCount
        var significantCount = fractionCount
        while significantCount > 0, decimal.fractionDigit(significantCount - 1) == 0 {
            significantCount -= 1
        }
        self.integer = number(decimal.integerCount, decimal.integerDigit)
        self.fraction = number(fractionCount, decimal.fractionDigit)
        self.fractionDigitCount = Cardinal(UInt(fractionCount))
        self.significantFraction = number(significantCount, decimal.fractionDigit)
        self.significantFractionDigitCount = Cardinal(UInt(significantCount))
        self.exponent = exponent
    }

    public init(_ value: some BinaryInteger) {
        self.init(Unicode.CLDR.Number.Decimal(value))
    }

    public init(_ text: some StringProtocol) throws(Unicode.CLDR.Number.Decimal.Error) {
        let separator = text.firstIndex(of: "c")
        let mantissa = try Unicode.CLDR.Number.Decimal(text[..<(separator ?? text.endIndex)])
        guard let separator else {
            self.init(mantissa)
            return
        }
        let exponent = try Unicode.CLDR.Number.Decimal(text[text.index(after: separator)...])
        guard !exponent.isNegative, exponent.fractionCount == 0, exponent.integerCount <= 2 else {
            throw .exponentOutOfRange
        }
        let shift = (0..<exponent.integerCount).reduce(0) { $0 * 10 + Int(exponent.integerDigit($1)) }
        let scaled = Unicode.CLDR.Number.Decimal(negative: mantissa.isNegative, digits: mantissa.digits, point: mantissa.point + shift)
        self.init(scaled.trimmed(toFractionDigits: 0), exponent: Cardinal(UInt(shift)))
    }
}

extension Unicode.CLDR.Plural.Operands {

    public func value(_ operand: Unicode.CLDR.Plural.Operand) -> Cardinal {
        switch operand {
        case .n, .i: integer
        case .v: fractionDigitCount
        case .w: significantFractionDigitCount
        case .f: fraction
        case .t: significantFraction
        case .c, .e: exponent
        }
    }
}
