import ISO_8601_1

extension Unicode.CLDR.Date.Field {

    func format(_ date: ISO.`8601`.`1`.CalendarDate, width: Int, _ record: Unicode.CLDR.Record) -> String {
        let number = record.number
        switch self {
        case .era:
            let names = record.eras(width == 4 ? .wide : width == 5 ? .narrow : .abbreviated)
            return names[date.year >= 1 ? 1 : 0]

        case .year:
            let year = date.year >= 1 ? date.year : 1 - date.year
            return width == 2
                ? number.localized(year % 100, minimumDigits: 2) : number.localized(year, minimumDigits: width)

        case .month, .standAloneMonth:
            let context: Unicode.CLDR.Context = self == .month ? .format : .standAlone
            return switch width {
            case 1, 2: number.localized(date.month, minimumDigits: width)
            case 3: record.months(.abbreviated, context)[Unicode.CLDR.Month(date)]
            case 4: record.months(.wide, context)[Unicode.CLDR.Month(date)]
            default: record.months(.narrow, context)[Unicode.CLDR.Month(date)]
            }

        case .day:
            return number.localized(date.day, minimumDigits: width)

        case .weekday, .standAloneWeekday:
            let context: Unicode.CLDR.Context = self == .weekday ? .format : .standAlone
            return switch width {
            case 4: record.days(.wide, context)[date.weekday]
            case 5: record.days(.narrow, context)[date.weekday]
            case 6: record.days(.short, context)[date.weekday]
            default: record.days(.abbreviated, context)[date.weekday]
            }
        }
    }
}
