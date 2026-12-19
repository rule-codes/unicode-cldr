extension Unicode.CLDR.Plural {

    public enum ZeroOneTwoFewManyOther: Unicode.CLDR.Plural.`Protocol` {
        case zero
        case one
        case two
        case few
        case many
        case other
    }
}

extension Unicode.CLDR.Plural.ZeroOneTwoFewManyOther {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .zero: self = .zero
        case .one: self = .one
        case .two: self = .two
        case .few: self = .few
        case .many: self = .many
        case .other: self = .other
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .zero: .zero
        case .one: .one
        case .two: .two
        case .few: .few
        case .many: .many
        case .other: .other
        }
    }
}
