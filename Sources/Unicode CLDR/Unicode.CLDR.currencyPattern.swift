public import IETF_BCP_47
public import ISO_4217

extension Unicode.CLDR {

    public static func currencyPattern(in tag: IETF.BCP.`47`.Tag) -> Number.Pattern {
        Resolution(tag).record.currencyData.pattern
    }

    public static func currencySymbol(_ currency: ISO.`4217`.Code, in tag: IETF.BCP.`47`.Tag) -> String {
        Resolution(tag).record.currencyData.symbols[currency.value] ?? currency.value
    }
}
