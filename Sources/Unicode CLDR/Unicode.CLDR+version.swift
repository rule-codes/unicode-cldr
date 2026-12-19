extension Unicode.CLDR {

    public struct Release: Hashable, Sendable {
        public let major: Int
        public let minor: Int
        public let patch: Int
    }

    public static let version = Release(major: 49, minor: 0, patch: 0)
}

extension Unicode.CLDR.Release: CustomStringConvertible {
    public var description: String {
        "\(major).\(minor).\(patch)"
    }
}
