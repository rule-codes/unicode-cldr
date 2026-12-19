extension Unicode.CLDR.List {

    public struct Pattern: Sendable, Hashable {

        public let start: String

        public let middle: String

        public let end: String

        public let two: String

        public init(start: String, middle: String, end: String, two: String) {
            self.start = start
            self.middle = middle
            self.end = end
            self.two = two
        }
    }
}
