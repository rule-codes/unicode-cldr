extension Unicode.CLDR.Plural {

    public enum OneManyOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case many
        case other
    }
}

extension Unicode.CLDR.Plural.OneManyOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .many: self = .many
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .many: .many
        case .other: .other
        }
    }
}
