import Testing
import Unicode_CLDR
import Unicode_CLDR_Test_Support

enum `Unicode.CLDR.Pattern Tests` {}

extension `Unicode.CLDR.Pattern Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.Unit {

    @Test
    func `a pattern describes itself by its text and a field by its letter`() throws {
        #expect(String(describing: try Unicode.CLDR.Date.Pattern("d MMMM y")) == "d MMMM y")
        for field in Unicode.CLDR.Date.Field.allCases {
            #expect(Unicode.CLDR.Date.Field(letter: field.letter) == field)
        }
    }

    @Test
    func `every style formats a date in its locale`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 11, day: 10)
        #expect(date.formatted(.full, in: .nl) == "dinsdag 10 november 2026")
        #expect(date.formatted(.medium, in: .nl) == "10 nov 2026")
        #expect(date.formatted(.short, in: .nl) == "10-11-2026")
        #expect(date.formatted(.full, in: .en) == "Tuesday, November 10, 2026")
        #expect(date.formatted(.short, in: .en) == "11/10/26")
        #expect(date.formatted(.long, in: .ja) == "2026年11月10日")
        #expect(date.formatted(.long, in: .ru) == "10 ноября 2026\u{202F}г.")
        #expect(date.formatted(.long, in: try IETF.BCP.`47`.Tag("de-AT")) == "10. November 2026")
    }

    @Test
    func `dates use the locale's default digits`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 11, day: 10)
        let bengali = try IETF.BCP.`47`.Tag("bn")
        #expect(Unicode.CLDR.digits(in: bengali) == ["০", "১", "২", "৩", "৪", "৫", "৬", "৭", "৮", "৯"])
        #expect(date.formatted(.long, in: bengali) == "১০ নভেম্বর, ২০২৬")
    }

    @Test
    func `every generated pattern is the parse of its text`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for style in Unicode.CLDR.Date.Style.allCases {
                let pattern = Unicode.CLDR.dateFormat(style, in: tag)
                #expect(try Unicode.CLDR.Date.Pattern(pattern.text) == pattern)
            }
        }
    }

    @Test
    func `quoted text is literal and two quotes are one`() throws {
        let pattern = try Unicode.CLDR.Date.Pattern("d 'de' MMMM 'o''clock' ''y")
        #expect(
            pattern.elements == [
                .field(.day, 1), .literal(" de "), .field(.month, 4), .literal(" o'clock '"), .field(.year, 1),
            ]
        )
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 3, day: 1)
        #expect(date.formatted(pattern, in: .es) == "1 de marzo o'clock '2026")
    }

    @Test
    func `fields take their width`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 3, day: 1)
        let pattern = try Unicode.CLDR.Date.Pattern("G GGGG GGGGG y yy yyyyy M MM MMM MMMM MMMMM LLLL d dd E EEEE EEEEE EEEEEE cccc")
        #expect(
            date.formatted(pattern, in: .en)
                == "AD Anno Domini A 2026 26 02026 3 03 Mar March M March 1 01 Sun Sunday S Su Sunday"
        )
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.`Edge Case` {

    @Test
    func `years before 1 count backwards in the era before`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 0, month: 1, day: 1)
        #expect(date.formatted(try Unicode.CLDR.Date.Pattern("y G"), in: .en) == "1 BC")
    }

    @Test
    func `fields a calendar date cannot fill are refused`() {
        #expect(throws: Unicode.CLDR.Date.Pattern.Error.unsupportedField("H", 2)) {
            try Unicode.CLDR.Date.Pattern("HH:mm")
        }
        #expect(throws: Unicode.CLDR.Date.Pattern.Error.unsupportedField("d", 3)) {
            try Unicode.CLDR.Date.Pattern("ddd")
        }
        #expect(throws: Unicode.CLDR.Date.Pattern.Error.unsupportedField("c", 1)) {
            try Unicode.CLDR.Date.Pattern("c")
        }
    }

    @Test
    func `an unterminated quote is refused`() {
        #expect(throws: Unicode.CLDR.Date.Pattern.Error.unterminatedQuote) {
            try Unicode.CLDR.Date.Pattern("d 'de MMMM")
        }
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.Unit {

    @Test
    func `each month of a date has its own name`() throws {
        let pattern = try Unicode.CLDR.Date.Pattern("MMMM")
        let names = try (1...12).map { try ISO.`8601`.`1`.CalendarDate(year: 2026, month: $0, day: 1).formatted(pattern, in: .en) }
        #expect(
            names == [
                "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December",
            ]
        )
    }

    @Test
    func `each width and context of a month and a weekday has its own names`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 3, day: 3)
        let pattern = try Unicode.CLDR.Date.Pattern("MMM|MMMM|MMMMM|LLL|LLLL|LLLLL|EEE|EEEE|EEEEE|EEEEEE|ccc|cccc|ccccc|cccccc")
        #expect(
            date.formatted(pattern, in: try IETF.BCP.`47`.Tag("ca"))
                == "de març|de març|MÇ|març|març|MÇ|dt.|dimarts|dt.|dt.|dt.|dimarts|dt.|dt."
        )
    }

    @Test
    func `the first and the last year of the calendar keep their number`() throws {
        let pattern = try Unicode.CLDR.Date.Pattern("y yy G")
        #expect(try ISO.`8601`.`1`.CalendarDate(year: 1, month: 1, day: 1).formatted(pattern, in: .en) == "1 01 AD")
        #expect(try ISO.`8601`.`1`.CalendarDate(year: 0, month: 1, day: 1).formatted(pattern, in: .en) == "1 01 BC")
        #expect(try ISO.`8601`.`1`.CalendarDate(year: 9999, month: 1, day: 1).formatted(pattern, in: .en) == "9999 99 AD")
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.`Edge Case` {

    @Test
    func `a letter that is no field of a date or a time is refused`() {
        #expect(throws: Unicode.CLDR.DateTime.Pattern.Error.unsupportedField("Q", 1)) {
            try Unicode.CLDR.DateTime.Pattern("y Q")
        }
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.Unit {

    @Test
    func `a weekday within a date and one that stands alone differ in Finnish`() throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 3, day: 3)
        #expect(date.formatted(try Unicode.CLDR.Date.Pattern("EEEE cccc"), in: .fi) == "tiistaina tiistai")
    }
}

extension `Unicode.CLDR.Pattern Tests`.Test.Unit {

    @Test
    func `a field is read back from its pattern letter`() {
        #expect(Unicode.CLDR.Date.Field.allCases.allSatisfy { Unicode.CLDR.Laws.spelling($0) })
        #expect(Unicode.CLDR.Time.Field.allCases.allSatisfy { Unicode.CLDR.Laws.spelling($0) })
    }

    @Test
    func `a letter that names a field is that field's letter`() {
        #expect("GyMLdEcKhHkmsSabBzvOZxXQ".allSatisfy { Unicode.CLDR.Laws.reading($0, as: Unicode.CLDR.Date.Field.self) })
        #expect("GyMLdEcKhHkmsSabBzvOZxXQ".allSatisfy { Unicode.CLDR.Laws.reading($0, as: Unicode.CLDR.Time.Field.self) })
    }
}
