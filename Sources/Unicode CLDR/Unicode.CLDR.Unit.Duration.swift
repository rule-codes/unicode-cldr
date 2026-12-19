extension Unicode.CLDR.Unit {

    public enum Duration: Sendable, Hashable, CaseIterable {
        case century
        case decade
        case year
        case quarter
        case month
        case week
        case day
        case hour
        case minute
        case second
        case millisecond
        case microsecond
        case nanosecond
    }
}
