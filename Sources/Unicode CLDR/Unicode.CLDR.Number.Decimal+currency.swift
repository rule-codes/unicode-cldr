public import IETF_BCP_47
public import ISO_4217

extension Unicode.CLDR.Number.Decimal {

    public func formatted(
        currency: ISO.`4217`.Code,
        _ format: Unicode.CLDR.Number.Format = .currency,
        in tag: IETF.BCP.`47`.Tag
    ) -> String {
        formattedParts(currency: currency, format, in: tag).map(\.text).joined()
    }

    public func formattedParts(
        currency: ISO.`4217`.Code,
        _ format: Unicode.CLDR.Number.Format = .currency,
        in tag: IETF.BCP.`47`.Tag
    ) -> [Unicode.CLDR.Number.Part] {
        let record = Unicode.CLDR.Resolution(tag).record
        let data = record.currencyData
        let number = record.number
        let localized = Unicode.CLDR.Number.Data(
            digits: number.digits,
            symbols: number.symbols,
            pattern: data.pattern,
            minimumGroupingDigits: number.minimumGroupingDigits
        )
        return format.parts(format.rounded(self, data.pattern), localized, currency: data.symbols[currency.value] ?? currency.value)
    }
}

extension Unicode.CLDR.Number.Format {

    public static let currency = Self()
}
