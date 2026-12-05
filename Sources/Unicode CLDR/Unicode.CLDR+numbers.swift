public import IETF_BCP_47
public import Cardinal

extension Unicode.CLDR {

    public static func symbols(in tag: IETF.BCP.`47`.Tag) -> Number.Symbols {
        Resolution(tag).record.number.symbols
    }

    public static func decimalPattern(in tag: IETF.BCP.`47`.Tag) -> Number.Pattern {
        Resolution(tag).record.number.pattern
    }

    public static func digits(in tag: IETF.BCP.`47`.Tag) -> [Character] {
        Resolution(tag).record.number.digits
    }

    public static func minimumGroupingDigits(in tag: IETF.BCP.`47`.Tag) -> Cardinal {
        Resolution(tag).record.number.minimumGroupingDigits
    }
}
