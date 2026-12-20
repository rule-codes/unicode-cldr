public import IETF_BCP_47

extension Double {

    public func formatted(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> String {
        formatted(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    public func formattedParts(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> [Unicode.CLDR.Number.Part] {
        formattedParts(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    func formatted(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> String {
        formattedParts(format, data).map(\.text).joined()
    }

    func formattedParts(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> [Unicode.CLDR.Number.Part] {
        guard let decimal = Unicode.CLDR.Number.Decimal(self) else {
            if isNaN {
                return [.nan(data.symbols.nan)]
            }
            return format.signed([.infinity(data.symbols.infinity)], negative: sign == .minus, zero: false, data, currency: nil)
        }
        return decimal.formattedParts(format, data)
    }
}
