public import ISO_8601_1

extension Unicode.CLDR {

    public enum Month: Int, Sendable, Hashable, CaseIterable {
        case january = 1
        case february = 2
        case march = 3
        case april = 4
        case may = 5
        case june = 6
        case july = 7
        case august = 8
        case september = 9
        case october = 10
        case november = 11
        case december = 12
    }
}

extension Unicode.CLDR.Month {

    public init(_ date: ISO.`8601`.`1`.CalendarDate) {
        self =
            switch date.month {
            case 1: .january
            case 2: .february
            case 3: .march
            case 4: .april
            case 5: .may
            case 6: .june
            case 7: .july
            case 8: .august
            case 9: .september
            case 10: .october
            case 11: .november
            default: .december
            }
    }

    var offset: Int {
        rawValue &- 1
    }
}
