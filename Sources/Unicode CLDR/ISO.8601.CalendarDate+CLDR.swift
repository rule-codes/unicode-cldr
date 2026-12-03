public import BCP_47
public import ISO_8601

extension ISO.`8601`.CalendarDate {

    public func formatted(_ style: CLDR.Date.Style, in tag: BCP47.Tag) -> String {
        let record = CLDR.Resolution(tag).record
        return record.date(style).format(self, record)
    }

    public func formatted(_ pattern: CLDR.Date.Pattern, in tag: BCP47.Tag) -> String {
        pattern.format(self, CLDR.Resolution(tag).record)
    }
}
