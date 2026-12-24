public import IETF_BCP_47

extension Double {

    public func formatted(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> String {
        formatted(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    public func formattedParts(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> [Unicode.CLDR.Number.Part] {
        formattedParts(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    func formatted(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> String {
        var text = ""
        for part in formattedParts(format, data) {
            text += part.text
        }
        return text
    }

    func formattedParts(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> [Unicode.CLDR.Number.Part] {
        guard let decimal = Unicode.CLDR.Number.Decimal(self) else {
            if isNaN {
                return [.nan(data.symbols.nan)]
            }
            return format.signed(negative: sign == .minus, zero: false, data, symbol: "¤", bodyCount: 1) { body in
                body.append(.infinity(data.symbols.infinity))
            }
        }
        return decimal.formattedParts(format, data)
    }
}
