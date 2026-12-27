extension Unicode.CLDR.Time.Field {

    func format(_ reading: Unicode.CLDR.Time.Reading, width: Int, _ record: Unicode.CLDR.Record) -> String {
        let number = record.number
        return switch self {
        case .hour(let cycle): number.localized(cycle.hour(reading.hour), minimumDigits: width)
        case .minute: number.localized(reading.minute, minimumDigits: width)
        case .second: number.localized(reading.second, minimumDigits: width)
        case .fraction: number.localized(Self.fraction(reading.nanoseconds, digits: width))
        case .period(let period): record.period(period, at: reading, width: width)
        case .zone(let zone): zone.format(reading.offset, width: width, record)
        }
    }

    static func fraction(_ nanoseconds: Int, digits: Int) -> String {
        let text = String(nanoseconds)
        let missing = 9 &- text.count
        let nine = missing > 0 ? String(repeating: "0", count: missing) + text : text
        return digits > 9 ? nine + String(repeating: "0", count: digits - 9) : String(nine.prefix(max(0, digits)))
    }
}
