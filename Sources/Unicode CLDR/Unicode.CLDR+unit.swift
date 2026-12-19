public import IETF_BCP_47

extension Unicode.CLDR {

    public static func unitPattern(_ unit: Unit.Duration, _ width: Unit.Width = .long, in tag: IETF.BCP.`47`.Tag) -> Unit.Pattern {
        Resolution(tag).unit(unit, width)
    }

    public static func unit(_ value: some BinaryInteger, _ unit: Unit.Duration, _ width: Unit.Width = .long, in tag: IETF.BCP.`47`.Tag) -> String {
        let resolution = Resolution(tag)
        let category = resolution.rules(.cardinal).category(for: Plural.Operands(value))
        let template = resolution.unit(unit, width)[category]
        return List.Pattern.substitute(template, value.formatted(.decimal, in: tag), "")
    }
}
