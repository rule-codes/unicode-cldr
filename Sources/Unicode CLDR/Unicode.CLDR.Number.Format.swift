public import Cardinal
internal import Product_Macro

extension Unicode.CLDR.Number {

    @Memberwise
    public struct Format: Sendable, Hashable {

        public var minimumIntegerDigits: Cardinal?

        public var minimumFractionDigits: Cardinal?

        public var maximumFractionDigits: Cardinal?

        public var minimumSignificantDigits: Cardinal?

        public var maximumSignificantDigits: Cardinal?

        public var grouping: Grouping = .auto

        public var sign: Sign = .auto

        public var rounding: Rounding = .halfEven

        public var increment: Cardinal = 1

        public var priority: Priority = .auto

        public var trailingZeros: TrailingZeros = .auto
    }
}

extension Unicode.CLDR.Number.Format {

    public static let decimal = Self()
}
