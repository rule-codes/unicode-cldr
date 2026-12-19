extension Unicode.CLDR.Plural {

    public enum ZeroOneOther: Unicode.CLDR.Plural.`Protocol` {
        case zero
        case one
        case other
    }
}

extension Unicode.CLDR.Plural.ZeroOneOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .zero: self = .zero
        case .one: self = .one
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .zero: .zero
        case .one: .one
        case .other: .other
        }
    }
}
