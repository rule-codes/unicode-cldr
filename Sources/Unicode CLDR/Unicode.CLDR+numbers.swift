public import BCP_47
public import Cardinal

extension Unicode.CLDR {

    public static func symbols(in tag: BCP47.Tag) -> Number.Symbols {
        Resolution(tag).record.number.symbols
    }

    public static func decimalPattern(in tag: BCP47.Tag) -> Number.Pattern {
        Resolution(tag).record.number.pattern
    }

    public static func digits(in tag: BCP47.Tag) -> [Character] {
        Resolution(tag).record.number.digits
    }

    public static func minimumGroupingDigits(in tag: BCP47.Tag) -> Cardinal {
        Resolution(tag).record.number.minimumGroupingDigits
    }
}
