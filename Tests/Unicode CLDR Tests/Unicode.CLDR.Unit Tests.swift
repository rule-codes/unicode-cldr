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
