public import Unicode_CLDR

extension Unicode.CLDR.Plural {

    public enum Laws {}
}

extension Unicode.CLDR.Plural.Laws {

    @inlinable
    public static func naming<P: Unicode.CLDR.Plural.`Protocol`>(_ plural: P) -> Bool {
        P(plural.category) == plural
    }

    @inlinable
    public static func selection<P: Unicode.CLDR.Plural.`Protocol`>(
        _ category: Unicode.CLDR.Plural.Category,
        as _: P.Type
    ) -> Bool {
        P(category).map { $0.category == category } ?? true
    }

    @inlinable
    public static func remainder<P: Unicode.CLDR.Plural.`Protocol`>(as _: P.Type) -> Bool {
        P.other.category == .other
    }
}
