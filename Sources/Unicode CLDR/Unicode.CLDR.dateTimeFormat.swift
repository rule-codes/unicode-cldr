public import IETF_BCP_47

extension Unicode.CLDR {

    public static func dateTimeFormat(
        _ date: Date.Style,
        _ time: Time.Style,
        clock: Time.Clock? = nil,
        joint: DateTime.Joint = .atTime,
        in tag: IETF.BCP.`47`.Tag
    ) -> DateTime.Pattern {
        let resolution = Resolution(tag)
        let record = resolution.record
        return resolution.joined(record.date(date), resolution.time(time, clock), record.joint(joint, date))
    }

    public static func dateTimeFormat(
        skeleton: DateTime.Skeleton,
        joint: DateTime.Joint = .standard,
        in tag: IETF.BCP.`47`.Tag
    ) -> DateTime.Pattern? {
        Resolution(tag).dateTime(skeleton, joint)
    }
}
