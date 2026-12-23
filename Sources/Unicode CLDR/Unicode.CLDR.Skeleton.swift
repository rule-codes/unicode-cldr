extension Unicode.CLDR {

    public struct Skeleton<Field: Unicode.CLDR.Field>: Sendable, Hashable, ExpressibleByStringLiteral {

        public let text: String

        public init(_ text: String) {
            self.text = text
        }

        public init(stringLiteral text: String) {
            self.init(text)
        }
    }
}

extension Unicode.CLDR.Skeleton where Field == Unicode.CLDR.Date.Field {

    public static var y: Self { "y" }
    public static var yM: Self { "yM" }
    public static var yMd: Self { "yMd" }
    public static var yMMM: Self { "yMMM" }
    public static var yMMMd: Self { "yMMMd" }
    public static var yMMMEd: Self { "yMMMEd" }
    public static var yMMMM: Self { "yMMMM" }
    public static var yMMMMd: Self { "yMMMMd" }
    public static var yMMMMEd: Self { "yMMMMEd" }
    public static var MMM: Self { "MMM" }
    public static var MMMM: Self { "MMMM" }
    public static var MMMd: Self { "MMMd" }
    public static var MMMMd: Self { "MMMMd" }
    public static var MMMEd: Self { "MMMEd" }
}

extension Unicode.CLDR.Skeleton where Field == Unicode.CLDR.Time.Field {

    public static var j: Self { "j" }
    public static var jm: Self { "jm" }
    public static var jms: Self { "jms" }
    public static var hm: Self { "hm" }
    public static var hms: Self { "hms" }
    public static var Hm: Self { "Hm" }
    public static var Hms: Self { "Hms" }
    public static var ms: Self { "ms" }
}
