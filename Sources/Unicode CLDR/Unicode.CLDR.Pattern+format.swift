import ISO_8601_1

extension Unicode.CLDR.Pattern {

    func format(_ write: (Field, Int) -> String) -> String {
        var result = ""
        for element in elements {
            switch element {
            case .literal(let text): result += text
            case .field(let field, let width): result += write(field, width)
            }
        }
        return result
    }
}

extension Unicode.CLDR.Pattern where Field == Unicode.CLDR.Date.Field {

    func format(_ date: ISO.`8601`.`1`.CalendarDate, _ record: Unicode.CLDR.Record) -> String {
        format { field, width in field.format(date, width: width, record) }
    }
}

extension Unicode.CLDR.Pattern where Field == Unicode.CLDR.Time.Field {

    func format(_ reading: Unicode.CLDR.Time.Reading, _ record: Unicode.CLDR.Record) -> String {
        format { field, width in field.format(reading, width: width, record) }
    }
}

extension Unicode.CLDR.Pattern where Field == Unicode.CLDR.DateTime.Field {

    func format(_ value: ISO.`8601`.`1`.DateTime, _ record: Unicode.CLDR.Record) -> String {
        let reading = Unicode.CLDR.Time.Reading(value)
        return format { field, width in
            switch field {
            case .date(let field): field.format(value.date, width: width, record)
            case .time(let field): field.format(reading, width: width, record)
            }
        }
    }
}
