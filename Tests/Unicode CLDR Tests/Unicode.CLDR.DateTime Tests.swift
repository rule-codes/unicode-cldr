import Testing
import Unicode_CLDR

@Suite struct `Unicode.CLDR.DateTime Tests` {

    static func value(_ hour: Int, offset minutes: Int = 0) throws -> ISO.`8601`.`1`.DateTime {
        try ISO.`8601`.`1`.DateTime(
            year: 2000,
            month: 1,
            day: 1,
            hour: hour,
            offset: ISO.`8601`.`1`.Timezone.Offset(seconds: minutes * 60)
        )
    }
}

extension `Unicode.CLDR.DateTime Tests` {

    @Test
    func `a date and a time are joined as in CLDR's own test data`() throws {
        let midnight = try Self.value(0)
        #expect(midnight.formatted(.full, .short, in: .en) == "Saturday, January 1, 2000 at 12:00\u{202F}AM")
        #expect(midnight.formatted(.full, .short, joint: .standard, in: .en) == "Saturday, January 1, 2000, 12:00\u{202F}AM")
    }

    @Test(arguments: [
        ("Mdjmsz", "1/1, 12:00:00\u{202F}AM GMT+10:30"),
        ("MMMMdjmsz", "January 1, 12:00:00\u{202F}AM GMT+10:30"),
        ("MdjmsO", "1/1, 12:00:00\u{202F}AM GMT+10:30"),
        ("MMMMdjmsO", "January 1, 12:00:00\u{202F}AM GMT+10:30"),
    ])
    func `a skeleton of a date and a time gives the text of CLDR's own test data`(skeleton: String, text: String) throws {
        let value = try Self.value(0, offset: 630)
        #expect(value.formatted(skeleton: Unicode.CLDR.DateTime.Skeleton(skeleton), in: .en) == text)
    }

    @Test
    func `each language joins a date and a time in its own way`() throws {
        let value = try Self.value(15)
        #expect(value.formatted(.long, .short, in: .nl) == "1 januari 2000 om 15:00")
        #expect(value.formatted(.medium, .short, in: .nl) == "1 jan 2000, 15:00")
        #expect(value.formatted(.long, .short, clock: .twelve, in: .nl) == "1 januari 2000 om 3:00 p.m.")
        #expect(value.formatted(.long, .short, in: .de) == "1. Januar 2000 um 15:00")
        #expect(value.formatted(.long, .short, in: .fr) == "1 janvier 2000 à 15:00")
        #expect(value.formatted(.long, .short, in: .ja) == "2000年1月1日 15:00")
        #expect(value.formatted(.long, .short, in: .ar) == "1 يناير 2000 في 3:00 م")
    }

    @Test
    func `a weekday and a time take the locale's own pattern`() throws {
        let value = try Self.value(15)
        #expect(value.formatted(skeleton: "Ejm", in: .nl) == "za 15:00")
        #expect(value.formatted(skeleton: "Ejm", in: .ja) == "15:00 (土)")
        #expect(value.formatted(skeleton: "yMMMEdjm", in: .en) == "Sat, Jan 1, 2000, 3:00\u{202F}PM")
        #expect(value.formatted(skeleton: "yMMMMEdjm", joint: .atTime, in: .en) == "Sat, January 1, 2000 at 3:00\u{202F}PM")
        #expect(value.formatted(skeleton: "yMMMd", in: .en) == "Jan 1, 2000")
        #expect(value.formatted(skeleton: "jm", in: .en) == "3:00\u{202F}PM")
    }

    @Test
    func `a pattern holds fields of a date and of a time`() throws {
        let pattern = try Unicode.CLDR.DateTime.Pattern("EEEE d MMMM 'at' HH:mm XXX")
        #expect(try Self.value(15).formatted(pattern, in: .en) == "Saturday 1 January at 15:00 Z")
    }

    @Test
    func `every joined pattern is the parse of its text`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for style in Unicode.CLDR.Date.Style.allCases {
                for joint in Unicode.CLDR.DateTime.Joint.allCases {
                    let pattern = Unicode.CLDR.dateTimeFormat(style, .short, joint: joint, in: tag)
                    #expect(try Unicode.CLDR.DateTime.Pattern(pattern.text) == pattern)
                    let fields = pattern.elements.filter { if case .field = $0 { true } else { false } }.count
                    let date = Unicode.CLDR.dateFormat(style, in: tag).elements.filter { if case .field = $0 { true } else { false } }.count
                    #expect(fields > date, "\(identifier) \(style)")
                }
            }
            let skeleton = try #require(Unicode.CLDR.dateTimeFormat(skeleton: "yMMMdjmsSSSz", in: tag))
            #expect(try Unicode.CLDR.DateTime.Pattern(skeleton.text) == skeleton)
        }
    }
}

extension `Unicode.CLDR.DateTime Tests` {

    @Test(arguments: ["yQQQjm", "yyyyjm", "yMMMdhhhh", "Q"])
    func `a skeleton of which one half is not held gives nothing`(skeleton: String) {
        #expect(Unicode.CLDR.dateTimeFormat(skeleton: Unicode.CLDR.DateTime.Skeleton(skeleton), in: .en) == nil)
    }
}

extension `Unicode.CLDR.DateTime Tests` {

    @Test(arguments: [
        ("es", "yMMMMEdjm", "sáb, 1 de enero de 2000, 15:00"), ("es", "yMMMMdjm", "1 de enero de 2000 a las 15:00"),
        ("ca", "yMMMdjm", "1 de gen. del 2000, 15:00"), ("ca", "yMdjm", "1/1/2000 15:00"),
    ])
    func `the length of the date in a skeleton chooses the words that join it to the time`(tag: String, skeleton: String, text: String) throws {
        let value = try Self.value(15)
        #expect(value.formatted(skeleton: Unicode.CLDR.DateTime.Skeleton(skeleton), joint: .atTime, in: try IETF.BCP.`47`.Tag(tag)) == text)
    }
}
