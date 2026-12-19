extension Unicode.CLDR.Plural {

    public enum OneFewManyOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case few
        case many
        case other
    }
}

extension Unicode.CLDR.Plural.OneFewManyOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .few: self = .few
        case .many: self = .many
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .few: .few
        case .many: .many
        case .other: .other
        }
    }
}
