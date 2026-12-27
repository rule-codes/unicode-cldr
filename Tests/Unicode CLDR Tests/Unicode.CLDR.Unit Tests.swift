import Testing
import Unicode_CLDR

enum `Unicode.CLDR.Unit Tests` {}

extension `Unicode.CLDR.Unit Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.Unit Tests`.Test.Unit {

    @Test
    func `a category without a form takes the other form`() {
        let pattern = Unicode.CLDR.Unit.Pattern(zero: nil, one: "{0} day", two: nil, few: nil, many: nil, other: "{0} days")
        #expect(pattern[.few] == "{0} days")
        #expect(pattern[.one] == "{0} day")
    }

    @Test
    func `a count takes the unit's form of its plural category`() {
        #expect(Unicode.CLDR.unit(1, .year, in: .en) == "1 year")
        #expect(Unicode.CLDR.unit(2, .year, in: .en) == "2 years")
        #expect(Unicode.CLDR.unit(1, .year, in: .nl) == "1 jaar")
        #expect(Unicode.CLDR.unit(2, .year, in: .nl) == "2 jaar")
        #expect(Unicode.CLDR.unit(2, .month, in: .nl) == "2 maanden")
        #expect(Unicode.CLDR.unit(2, .year, .short, in: .nl) == "2 jr")
        #expect(Unicode.CLDR.unit(2, .year, in: .pl) == "2 lata")
        #expect(Unicode.CLDR.unit(5, .year, in: .pl) == "5 lat")
    }

    @Test
    func `a conjunction and a unit follow CLDR in English and Dutch`() {
        #expect(Unicode.CLDR.list(["a", "b", "c"], in: .en) == "a, b, and c")
        #expect(Unicode.CLDR.list(["a", "b", "c"], in: .nl) == "a, b en c")
        #expect(Unicode.CLDR.unitPattern(.year, in: .en).one == "{0} year")
        #expect(Unicode.CLDR.unitPattern(.year, in: .nl).other == "{0} jaar")
    }
}

extension `Unicode.CLDR.Unit Tests`.Test.`Edge Case` {

    @Test
    func `a locale without its own data takes its parent's`() throws {
        #expect(Unicode.CLDR.unit(2, .day, in: try IETF.BCP.`47`.Tag("nl-BE")) == "2 dagen")
    }
}

extension `Unicode.CLDR.Unit Tests`.Test.Unit {

    @Test(arguments: [
        (Unicode.CLDR.Unit.Duration.century, "3 centuries", "3 c", "3c"), (.decade, "3 decades", "3 dec", "3dec"),
        (.year, "3 years", "3 yrs", "3y"), (.quarter, "3 quarters", "3 qtrs", "3q"), (.month, "3 months", "3 mths", "3m"),
        (.week, "3 weeks", "3 wks", "3w"), (.day, "3 days", "3 days", "3d"), (.hour, "3 hours", "3 hr", "3h"),
        (.minute, "3 minutes", "3 min", "3m"), (.second, "3 seconds", "3 sec", "3s"), (.millisecond, "3 milliseconds", "3 ms", "3ms"),
        (.microsecond, "3 microseconds", "3 μs", "3μs"), (.nanosecond, "3 nanoseconds", "3 ns", "3ns"),
    ])
    func `each unit has its own words in each width`(unit: Unicode.CLDR.Unit.Duration, long: String, short: String, narrow: String) {
        #expect(Unicode.CLDR.unit(3, unit, .long, in: .en) == long)
        #expect(Unicode.CLDR.unit(3, unit, .short, in: .en) == short)
        #expect(Unicode.CLDR.unit(3, unit, .narrow, in: .en) == narrow)
    }

    @Test
    func `a language with six plural forms gives each its own words`() {
        let days = Unicode.CLDR.unitPattern(.day, in: .ar)
        #expect(days[.zero] == "{0} يوم")
        #expect(days[.one] == "يوم")
        #expect(days[.two] == "يومان")
        #expect(days[.few] == "{0} أيام")
        #expect(days[.many] == "{0} يومًا")
        #expect(days[.other] == "{0} يوم")
    }
}

extension `Unicode.CLDR.Unit Tests`.Test.`Edge Case` {

    @Test
    func `a language without data takes the words of root`() throws {
        #expect(Unicode.CLDR.unit(3, .day, in: try IETF.BCP.`47`.Tag("tlh")) == "3 days")
    }
}
