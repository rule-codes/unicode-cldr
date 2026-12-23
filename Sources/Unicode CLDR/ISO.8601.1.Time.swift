public import IETF_BCP_47
public import ISO_8601_1

extension ISO.`8601`.`1`.Time {

    public func formatted(
        _ style: Unicode.CLDR.Time.Style,
        clock: Unicode.CLDR.Time.Clock? = nil,
        in tag: IETF.BCP.`47`.Tag
    ) -> String {
        formatted(Unicode.CLDR.timeFormat(style, clock: clock, in: tag), in: tag)
    }

    public func formatted(_ pattern: Unicode.CLDR.Time.Pattern, in tag: IETF.BCP.`47`.Tag) -> String {
        pattern.format(Unicode.CLDR.Time.Reading(self), Unicode.CLDR.Resolution(tag).record)
    }

    public func formatted(skeleton: Unicode.CLDR.Time.Skeleton, in tag: IETF.BCP.`47`.Tag) -> String? {
        Unicode.CLDR.timeFormat(skeleton: skeleton, in: tag).map { formatted($0, in: tag) }
    }
}
