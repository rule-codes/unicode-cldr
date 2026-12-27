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

    #if _pointerBitWidth(_64)
        static let cap: UInt = 100_000_000_000_000_000
    #else
        static let cap: UInt = 100_000_000
    #endif

    public init(_ decimal: Unicode.CLDR.Number.Decimal, exponent: Cardinal = .zero) {
        func number(_ count: Int, _ digit: (Int) -> UInt8) -> Cardinal {
            var value: UInt = 0
            var large: UInt = 0
            for index in stride(from: 0, to: count, by: 1) {
                value = value &* 10 &+ UInt(digit(index))
                while value >= Self.cap {
                    large = Self.cap
                    value &-= Self.cap
                }
            }
            return Cardinal(large &+ value)
        }
        let fractionCount = decimal.fractionCount
        var significantCount = fractionCount
        while significantCount > 0, decimal.fractionDigit(significantCount - 1) == 0 {
            significantCount -= 1
        }
        self.integer = number(decimal.integerCount, decimal.digits.digit(at:))
        self.fraction = number(fractionCount, decimal.fractionDigit)
        self.fractionDigitCount = Cardinal(UInt(clamping: fractionCount))
        self.significantFraction = number(significantCount, decimal.fractionDigit)
        self.significantFractionDigitCount = Cardinal(UInt(clamping: significantCount))
        self.exponent = exponent
    }

    public init(_ value: some BinaryInteger) {
        self.init(Unicode.CLDR.Number.Decimal(value))
    }

    public init(_ text: some StringProtocol) throws(Unicode.CLDR.Number.Decimal.Error) {
        let separator = text.firstIndex(of: "c")
        let mantissa = try Unicode.CLDR.Number.Decimal(text.prefix { $0 != "c" })
        guard let separator else {
            self.init(mantissa)
            return
        }
        let exponent = try Unicode.CLDR.Number.Decimal(text[text.index(after: separator)...])
        guard !exponent.isNegative, exponent.fractionCount == 0, exponent.integerCount <= 2 else {
            throw .exponentOutOfRange
        }
        let shift = Int(exponent.fractionDigit(-2)) * 10 + Int(exponent.fractionDigit(-1))
        let scaled = Unicode.CLDR.Number.Decimal(negative: mantissa.isNegative, digits: mantissa.digits, point: mantissa.point &+ shift)
        self.init(scaled.trimmed(toFractionDigits: 0), exponent: Cardinal(UInt(clamping: shift)))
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
