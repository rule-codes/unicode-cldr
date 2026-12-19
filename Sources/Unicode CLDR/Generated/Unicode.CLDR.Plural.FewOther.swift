extension Unicode.CLDR.Plural {

    public enum FewOther: Unicode.CLDR.Plural.`Protocol` {
        case few
        case other
    }
}

extension Unicode.CLDR.Plural.FewOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .few: self = .few
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .few: .few
        case .other: .other
        }
    }
}
