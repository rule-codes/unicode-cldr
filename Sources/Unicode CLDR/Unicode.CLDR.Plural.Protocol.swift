public protocol __UnicodeCLDRPluralProtocol: Sendable, Hashable, CaseIterable {

    static var other: Self { get }

    init?(_ category: Unicode.CLDR.Plural.Category)

    var category: Unicode.CLDR.Plural.Category { get }
}

extension Unicode.CLDR.Plural {

    public typealias `Protocol` = __UnicodeCLDRPluralProtocol
}
