public import IETF_BCP_47
public import ISO_8601_1

extension ISO.`8601`.`1`.DateTime {

    public func formatted(
        _ date: Unicode.CLDR.Date.Style,
        _ time: Unicode.CLDR.Time.Style,
        clock: Unicode.CLDR.Time.Clock? = nil,
        joint: Unicode.CLDR.DateTime.Joint = .atTime,
        in tag: IETF.BCP.`47`.Tag
    ) -> String {
        formatted(Unicode.CLDR.dateTimeFormat(date, time, clock: clock, joint: joint, in: tag), in: tag)
    }

    public func formatted(_ pattern: Unicode.CLDR.DateTime.Pattern, in tag: IETF.BCP.`47`.Tag) -> String {
        pattern.format(self, Unicode.CLDR.Resolution(tag).record)
    }

    public func formatted(
        skeleton: Unicode.CLDR.DateTime.Skeleton,
        joint: Unicode.CLDR.DateTime.Joint = .standard,
        in tag: IETF.BCP.`47`.Tag
    ) -> String? {
        Unicode.CLDR.dateTimeFormat(skeleton: skeleton, joint: joint, in: tag).map { formatted($0, in: tag) }
    }
}
