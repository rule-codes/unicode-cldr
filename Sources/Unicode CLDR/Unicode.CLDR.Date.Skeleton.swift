extension Unicode.CLDR.Date {

    public struct Skeleton: Sendable, Hashable, ExpressibleByStringLiteral {

        public let text: String

        public init(_ text: String) {
            self.text = text
        }

        public init(stringLiteral text: String) {
            self.init(text)
        }
    }
}

extension Unicode.CLDR.Date.Skeleton {

    public static let y: Self = "y"
    public static let yM: Self = "yM"
    public static let yMd: Self = "yMd"
    public static let yMMM: Self = "yMMM"
    public static let yMMMd: Self = "yMMMd"
    public static let yMMMEd: Self = "yMMMEd"
    public static let yMMMM: Self = "yMMMM"
    public static let yMMMMd: Self = "yMMMMd"
    public static let yMMMMEd: Self = "yMMMMEd"
    public static let MMM: Self = "MMM"
    public static let MMMM: Self = "MMMM"
    public static let MMMd: Self = "MMMd"
    public static let MMMMd: Self = "MMMMd"
    public static let MMMEd: Self = "MMMEd"
}
