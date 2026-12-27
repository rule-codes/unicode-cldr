import ISO_8601_1

extension Unicode.CLDR.Time.Zone {

    struct Data {

        let positive: String

        let negative: String

        let offset: String

        let unknown: String

        let append: String
    }
}

extension Unicode.CLDR.Time.Zone.Data {

    func localized(_ offset: ISO.`8601`.`1`.Timezone.Offset, isLong: Bool, _ number: Unicode.CLDR.Number.Data) -> String {
        let minutes = offset.minutes
        let pattern = offset.seconds < 0 ? negative : positive
        let sign = pattern.prefix { $0 != "H" }
        var text = sign + number.localized(minutes / 60, minimumDigits: isLong ? 2 : 1)
        if isLong || minutes % 60 != 0 {
            text += pattern.dropFirst(sign.count).drop { $0 == "H" }.prefix { $0 != "m" }
            text += number.localized(minutes % 60, minimumDigits: 2)
        }
        return Unicode.CLDR.List.Pattern.substitute(self.offset, String(text), "")
    }
}
