import Testing
import Unicode_CLDR

enum `Unicode.CLDR Tests` {}

extension `Unicode.CLDR Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR Tests`.Test.Unit {

    @Test
    func `the point of use reads as the issue sketches it`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 11, day: 10)
        #expect(date.formatted(.long, in: .nl) == "10 november 2026")
        #expect(date.formatted(.long, in: .en) == "November 10, 2026")
        #expect(date.formatted(.long, in: try IETF.BCP.`47`.Tag("en-GB")) == "10 November 2026")
        #expect(Unicode.CLDR.months(.wide, in: .nl)[.march] == "maart")
        #expect(Unicode.CLDR.plural(3, in: .nl) == .other)
        #expect(1234.5.formatted(.decimal, in: .nl) == "1.234,5")
    }

    @Test
    func `the data is CLDR 49 at modern coverage`() {
        #expect(Unicode.CLDR.version.description == "49.0.0")
        #expect(Unicode.CLDR.identifiers.count == 421)
        #expect(Unicode.CLDR.identifiers.contains("nl"))
        #expect(Unicode.CLDR.identifiers.contains("und"))
        #expect(!Unicode.CLDR.identifiers.contains("fy"))
    }

    @Test
    func `month and weekday names come in every width and context`() {
        #expect(Unicode.CLDR.months(.abbreviated, in: .nl)[.march] == "mrt")
        #expect(Unicode.CLDR.months(.narrow, in: .nl)[.march] == "M")
        #expect(Unicode.CLDR.months(.wide, in: .ru, context: .format)[.march] == "марта")
        #expect(Unicode.CLDR.months(.wide, in: .ru, context: .standAlone)[.march] == "март")
        #expect(Unicode.CLDR.days(.wide, in: .nl)[.monday] == "maandag")
        #expect(Unicode.CLDR.days(.abbreviated, in: .en)[.sunday] == "Sun")
        #expect(Unicode.CLDR.days(.short, in: .en)[.sunday] == "Su")
        #expect(Unicode.CLDR.days(.narrow, in: .en, context: .standAlone)[.sunday] == "S")
    }

    @Test
    func `every identifier names twelve months and seven days`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for width in Unicode.CLDR.Months.Width.allCases {
                for context in Unicode.CLDR.Context.allCases {
                    #expect(Unicode.CLDR.months(width, in: tag, context: context).names.count == 12)
                }
            }
            for width in Unicode.CLDR.Days.Width.allCases {
                for context in Unicode.CLDR.Context.allCases {
                    #expect(Unicode.CLDR.days(width, in: tag, context: context).names.count == 7)
                }
            }
        }
    }
}

extension `Unicode.CLDR Tests`.Test.Unit {

    @Test
    func `the character order of a locale is its direction`() throws {
        #expect(Unicode.CLDR.direction(in: .en) == .leftToRight)
        #expect(Unicode.CLDR.direction(in: .ar) == .rightToLeft)
        #expect(Unicode.CLDR.direction(in: try IETF.BCP.`47`.Tag("he")) == .rightToLeft)
        #expect(Unicode.CLDR.direction(in: try IETF.BCP.`47`.Tag("fa-AF")) == .rightToLeft)
        #expect(Unicode.CLDR.direction(in: try IETF.BCP.`47`.Tag("kk-Arab")) == .rightToLeft)
        #expect(Unicode.CLDR.direction(in: try IETF.BCP.`47`.Tag("kk")) == .leftToRight)
        let rightToLeft = try Unicode.CLDR.identifiers.filter { Unicode.CLDR.direction(in: try IETF.BCP.`47`.Tag($0)) == .rightToLeft }
        #expect(rightToLeft.count == 38)
    }
}

extension `Unicode.CLDR Tests`.Test.`Edge Case` {

    @Test
    func `a language outside modern coverage falls back to root`() throws {
        let frisian = try IETF.BCP.`47`.Tag("fy")
        #expect(Unicode.CLDR.identifier(in: frisian) == "und")
        #expect(Unicode.CLDR.months(.wide, in: frisian)[.march] == "M03")
    }
}

extension `Unicode.CLDR Tests`.Test.Unit {

    @Test
    func `every locale has a value for each question`() throws {
        let start = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 1, day: 31)
        let end = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 5)
        let time = try ISO.`8601`.`1`.Time(hour: 12, minute: 30, offset: .utc)
        let pattern = try Unicode.CLDR.Time.Pattern("B zzzz")
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for context in [Unicode.CLDR.Context.format, .standAlone] {
                for width in Unicode.CLDR.Months.Width.allCases {
                    #expect(Unicode.CLDR.months(width, in: tag, context: context).names.count == 12)
                }
                for width in Unicode.CLDR.Days.Width.allCases {
                    #expect(Unicode.CLDR.days(width, in: tag, context: context).names.count == 7)
                }
            }
            for width in Unicode.CLDR.List.Width.allCases {
                for kind in Unicode.CLDR.List.Kind.allCases {
                    #expect(Unicode.CLDR.list(["A", "B"], kind, width, in: tag).contains("A"))
                }
                #expect(!Unicode.CLDR.digits(in: tag).isEmpty)
            }
            for width in Unicode.CLDR.Unit.Width.allCases {
                for unit in Unicode.CLDR.Unit.Duration.allCases {
                    #expect(!Unicode.CLDR.unitPattern(unit, width, in: tag).other.isEmpty)
                }
            }
            #expect(start.formatted(through: end, skeleton: .yMMMd, in: tag) != nil)
            #expect(!time.formatted(pattern, in: tag).isEmpty)
            #expect(time.formatted(skeleton: .jm, in: tag) != nil)
        }
    }
}
