extension Unicode.CLDR.Plural {

    public enum OneOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case other
    }
}

extension Unicode.CLDR.Plural.OneOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .other: .other
        }
    }
}
