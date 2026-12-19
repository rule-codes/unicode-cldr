extension Unicode.CLDR.Plural {

    public enum ZeroOneFewOther: Unicode.CLDR.Plural.`Protocol` {
        case zero
        case one
        case few
        case other
    }
}

extension Unicode.CLDR.Plural.ZeroOneFewOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .zero: self = .zero
        case .one: self = .one
        case .few: self = .few
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .zero: .zero
        case .one: .one
        case .few: .few
        case .other: .other
        }
    }
}
