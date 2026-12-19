extension Unicode.CLDR.Plural {

    public enum ManyOther: Unicode.CLDR.Plural.`Protocol` {
        case many
        case other
    }
}

extension Unicode.CLDR.Plural.ManyOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .many: self = .many
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .many: .many
        case .other: .other
        }
    }
}
