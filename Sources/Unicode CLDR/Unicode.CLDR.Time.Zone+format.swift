import ISO_8601_1

extension Unicode.CLDR.Time.Zone {

    func format(_ offset: ISO.`8601`.`1`.Timezone.Offset?, width: Int, _ record: Unicode.CLDR.Record) -> String {
        guard let offset else {
            return record.zone.unknown
        }
        return switch self {
        case .specific, .generic, .localized: record.zone.localized(offset, isLong: width == 4, record.number)
        case .basic where width == 4: record.zone.localized(offset, isLong: true, record.number)
        case .basic where width == 5: Self.iso(offset, width: 5, isZulu: true)
        case .basic: Self.iso(offset, width: 4, isZulu: false)
        case .iso: Self.iso(offset, width: width, isZulu: false)
        case .isoWithZulu: Self.iso(offset, width: width, isZulu: true)
        }
    }

    static func iso(_ offset: ISO.`8601`.`1`.Timezone.Offset, width: Int, isZulu: Bool) -> String {
        if isZulu, offset == .utc {
            return "Z"
        }
        let minutes = Int(offset.seconds.magnitude) / 60
        let hour = (offset.seconds < 0 ? "-" : "+") + padded(minutes / 60)
        if width == 1, minutes % 60 == 0 {
            return hour
        }
        return hour + (width == 3 || width == 5 ? ":" : "") + padded(minutes % 60)
    }

    static func padded(_ value: Int) -> String {
        value < 10 ? "0\(value)" : "\(value)"
    }
}
