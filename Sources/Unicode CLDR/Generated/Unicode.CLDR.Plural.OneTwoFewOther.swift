extension Unicode.CLDR.Plural {

    public enum OneTwoFewOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case two
        case few
        case other
    }
}

extension Unicode.CLDR.Plural.OneTwoFewOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .two: self = .two
        case .few: self = .few
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .two: .two
        case .few: .few
        case .other: .other
        }
    }
}
