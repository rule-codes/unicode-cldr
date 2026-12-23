public import IETF_BCP_47
public import ISO_8601_1

extension ISO.`8601`.`1`.CalendarDate {

    public func formatted(_ style: Unicode.CLDR.Date.Style, in tag: IETF.BCP.`47`.Tag) -> String {
        let record = Unicode.CLDR.Resolution(tag).record
        return record.date(style).format(self, record)
    }

    public func formatted(_ pattern: Unicode.CLDR.Date.Pattern, in tag: IETF.BCP.`47`.Tag) -> String {
        pattern.format(self, Unicode.CLDR.Resolution(tag).record)
    }
}

extension ISO.`8601`.`1`.CalendarDate {

    public func formatted(skeleton: Unicode.CLDR.Date.Skeleton, in tag: IETF.BCP.`47`.Tag) -> String? {
        let record = Unicode.CLDR.Resolution(tag).record
        return record.skeleton(skeleton)?.format(self, record)
    }

    public func formatted(through end: ISO.`8601`.`1`.CalendarDate, skeleton: Unicode.CLDR.Date.Skeleton, in tag: IETF.BCP.`47`.Tag) -> String? {
        Unicode.CLDR.Resolution(tag).record.interval(from: self, to: end, skeleton)
    }
}
