import Cardinal

extension Unicode.CLDR.Number {

    struct Data: Sendable {

        let digits: [Character]

        let symbols: Symbols

        let pattern: Pattern

        let minimumGroupingDigits: Cardinal
    }
}

extension Unicode.CLDR.Number.Data {

    func digit(_ value: UInt8) -> Character {
        digits[Int(value)]
    }

    func localized(_ value: Int, minimumDigits: Int) -> String {
        let text = String(value)
        let missing = minimumDigits &- text.count
        return localized(missing > 0 ? String(repeating: "0", count: missing) + text : text)
    }

    func localized(_ text: String) -> String {
        var localized = ""
        for byte in text.utf8 {
            if let digit = digits.dropFirst(Int(byte &- 48)).first {
                localized.append(digit)
            }
        }
        return localized
    }
}
