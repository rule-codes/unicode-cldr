public import IETF_BCP_47

extension Unicode.CLDR {

    public static func pluralRules(_ kind: Plural.Kind = .cardinal, in tag: IETF.BCP.`47`.Tag) -> Plural.Rules {
        Resolution(tag).rules(kind)
    }

    public static func plural(_ operands: Plural.Operands, _ kind: Plural.Kind = .cardinal, in tag: IETF.BCP.`47`.Tag) -> Plural.Category {
        Resolution(tag).rules(kind).category(for: operands)
    }

    public static func plural(_ value: some BinaryInteger, _ kind: Plural.Kind = .cardinal, in tag: IETF.BCP.`47`.Tag) -> Plural.Category {
        plural(Plural.Operands(value), kind, in: tag)
    }

    public static func plural(_ value: Number.Decimal, _ kind: Plural.Kind = .cardinal, in tag: IETF.BCP.`47`.Tag) -> Plural.Category {
        plural(Plural.Operands(value), kind, in: tag)
    }
}
