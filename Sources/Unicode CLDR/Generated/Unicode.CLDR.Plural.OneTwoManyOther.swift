extension Unicode.CLDR.Plural {

    public enum OneTwoManyOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case two
        case many
        case other
    }
}

extension Unicode.CLDR.Plural.OneTwoManyOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .two: self = .two
        case .many: self = .many
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .two: .two
        case .many: .many
        case .other: .other
        }
    }
}
