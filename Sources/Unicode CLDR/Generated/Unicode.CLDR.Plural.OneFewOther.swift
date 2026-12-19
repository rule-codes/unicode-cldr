extension Unicode.CLDR.Plural {

    public enum OneFewOther: Unicode.CLDR.Plural.`Protocol` {
        case one
        case few
        case other
    }
}

extension Unicode.CLDR.Plural.OneFewOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .one: self = .one
        case .few: self = .few
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .one: .one
        case .few: .few
        case .other: .other
        }
    }
}
