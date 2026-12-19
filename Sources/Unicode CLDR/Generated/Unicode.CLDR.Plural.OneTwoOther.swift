extension Unicode.CLDR.Plural {

    public enum OneTwoOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case two
        case other
    }
}

extension Unicode.CLDR.Plural.OneTwoOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .two: self = .two
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .two: .two
        case .other: .other
        }
    }
}
