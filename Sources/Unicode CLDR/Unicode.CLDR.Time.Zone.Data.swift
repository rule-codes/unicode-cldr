import ISO_8601_1

extension Unicode.CLDR.Time.Zone {

    struct Data {

        let positive: Substring

        let negative: Substring

        let offset: String

        let unknown: String

        let append: Substring
    }
}

extension Unicode.CLDR.Time.Zone.Data {

    init(_ encoded: String) {
        let lines = encoded.split(separator: "\n")
        let hours = lines[0].split(separator: ";")
        self.init(
            positive: hours[0],
            negative: hours[1],
            offset: String(lines[1]),
            unknown: String(lines[2]),
            append: lines[3]
        )
    }

    func localized(_ offset: ISO.`8601`.`1`.Timezone.Offset, isLong: Bool, _ number: Unicode.CLDR.Number.Data) -> String {
        let minutes = Int(offset.seconds.magnitude) / 60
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
