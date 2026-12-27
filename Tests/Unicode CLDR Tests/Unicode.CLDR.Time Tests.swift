import Testing
import Unicode_CLDR

@Suite struct `Unicode.CLDR.Time Tests` {

    static let midnight = (0, 0, 0)

    static let morning = (8, 50, 7)

    static let noon = (12, 0, 0)

    static func time(_ clock: (Int, Int, Int), nanoseconds: Int = 0, offset minutes: Int? = nil) throws -> ISO.`8601`.`1`.Time {
        try ISO.`8601`.`1`.Time(
            hour: clock.0,
            minute: clock.1,
            second: clock.2,
            nanoseconds: nanoseconds,
            offset: minutes.map { try ISO.`8601`.`1`.Timezone.Offset(seconds: $0 * 60) }
        )
    }

    static func pattern(_ text: String) throws -> Unicode.CLDR.Time.Pattern {
        try Unicode.CLDR.Time.Pattern(text)
    }
}

extension `Unicode.CLDR.Time Tests` {

    @Test(arguments: [
        ("en", "12:00\u{202F}AM", "8:50\u{202F}AM", "12:00\u{202F}PM"),
        ("ar-SA", "١٢:٠٠ ص", "٨:٥٠ ص", "١٢:٠٠ م"),
        ("th-TH", "00:00 น.", "08:50 น.", "12:00 น."),
        ("ja-JP", "0:00", "8:50", "12:00"),
    ])
    func `the short style gives the text of CLDR's own test data`(tag: String, midnight: String, morning: String, noon: String) throws {
        let tag = try IETF.BCP.`47`.Tag(tag)
        #expect(try Self.time(Self.midnight).formatted(.short, in: tag) == midnight)
        #expect(try Self.time(Self.morning).formatted(.short, in: tag) == morning)
        #expect(try Self.time(Self.noon).formatted(.short, in: tag) == noon)
    }

    @Test(arguments: [
        ("en", "jms", "12:00:00\u{202F}AM", "8:50:07\u{202F}AM", "12:00:00\u{202F}PM"),
        ("en", "Hms", "00:00:00", "08:50:07", "12:00:00"),
        ("ar-SA", "jms", "١٢:٠٠:٠٠ ص", "٨:٥٠:٠٧ ص", "١٢:٠٠:٠٠ م"),
        ("ar-SA", "Hms", "٠٠:٠٠:٠٠", "٠٨:٥٠:٠٧", "١٢:٠٠:٠٠"),
        ("th-TH", "jms", "00:00:00", "08:50:07", "12:00:00"),
        ("ja-JP", "jms", "0:00:00", "8:50:07", "12:00:00"),
        ("ja-JP", "hms", "午前0:00:00", "午前8:50:07", "午後0:00:00"),
    ])
    func `a skeleton gives the text of CLDR's own test data`(
        tag: String,
        skeleton: String,
        midnight: String,
        morning: String,
        noon: String
    ) throws {
        let tag = try IETF.BCP.`47`.Tag(tag)
        let skeleton = Unicode.CLDR.Time.Skeleton(skeleton)
        #expect(try Self.time(Self.midnight).formatted(skeleton: skeleton, in: tag) == midnight)
        #expect(try Self.time(Self.morning).formatted(skeleton: skeleton, in: tag) == morning)
        #expect(try Self.time(Self.noon).formatted(skeleton: skeleton, in: tag) == noon)
    }

    @Test(arguments: [
        ("en", "GMT+0", "GMT+10:30"), ("ar-SA", "غرينتش+٠", "غرينتش+١٠:٣٠"), ("th-TH", "GMT+0", "GMT+10:30"), ("ja-JP", "GMT+0", "GMT+10:30"),
    ])
    func `an offset gives the text of CLDR's own test data`(tag: String, zero: String, adelaide: String) throws {
        let tag = try IETF.BCP.`47`.Tag(tag)
        let midnight = Self.midnight
        #expect(try Self.time(midnight, offset: 0).formatted(skeleton: "O", in: tag) == zero)
        #expect(try Self.time(midnight, offset: 630).formatted(skeleton: "O", in: tag) == adelaide)
    }

    @Test(arguments: [
        ("en", "h:mm:ss\u{202F}a zzzz", "h:mm:ss\u{202F}a z", "h:mm:ss\u{202F}a", "h:mm\u{202F}a"),
        ("nl", "HH:mm:ss zzzz", "HH:mm:ss z", "HH:mm:ss", "HH:mm"),
        ("de", "HH:mm:ss zzzz", "HH:mm:ss z", "HH:mm:ss", "HH:mm"),
        ("fr", "HH:mm:ss zzzz", "HH:mm:ss z", "HH:mm:ss", "HH:mm"),
        ("ja", "H時mm分ss秒 zzzz", "H:mm:ss z", "H:mm:ss", "H:mm"),
        ("ar", "h:mm:ss a zzzz", "h:mm:ss a z", "h:mm:ss a", "h:mm a"),
        ("zh-TW", "Bh:mm:ss [zzzz]", "Bh:mm:ss [z]", "Bh:mm:ss", "Bh:mm"),
    ])
    func `every style takes the pattern of CLDR's charts`(tag: String, full: String, long: String, medium: String, short: String) throws {
        let tag = try IETF.BCP.`47`.Tag(tag)
        #expect(Unicode.CLDR.timeFormat(.full, in: tag).text == full)
        #expect(Unicode.CLDR.timeFormat(.long, in: tag).text == long)
        #expect(Unicode.CLDR.timeFormat(.medium, in: tag).text == medium)
        #expect(Unicode.CLDR.timeFormat(.short, in: tag).text == short)
    }

    @Test
    func `midnight and noon take the number of each hour cycle`() throws {
        let pattern = try Self.pattern("K h H k")
        #expect(try Self.time(Self.midnight).formatted(pattern, in: .en) == "0 12 0 24")
        #expect(try Self.time(Self.noon).formatted(pattern, in: .en) == "0 12 12 12")
        #expect(try Self.time((23, 0, 0)).formatted(pattern, in: .en) == "11 11 23 23")
        #expect(try Self.time((24, 0, 0)).formatted(pattern, in: .en) == "0 12 0 24")
    }

    @Test(arguments: [
        ("en", Unicode.CLDR.Time.Cycle.h12), ("nl", .h23), ("en-GB", .h23), ("en-NL", .h23), ("en-US", .h12), ("fr-CA", .h23),
        ("en-CA", .h12), ("ar", .h12), ("ja", .h23), ("zh-TW", .h12), ("zh", .h23), ("en-XK", .h23), ("es-MX", .h12), ("es", .h23),
    ])
    func `a language and region prefer an hour cycle`(tag: String, cycle: Unicode.CLDR.Time.Cycle) throws {
        #expect(Unicode.CLDR.cycle(in: try IETF.BCP.`47`.Tag(tag)) == cycle)
    }

    @Test
    func `the caller chooses 12 or 24 hours`() throws {
        let time = try Self.time((15, 4, 5), offset: 60)
        #expect(time.formatted(.short, clock: .twelve, in: .nl) == "3:04 p.m.")
        #expect(time.formatted(.short, clock: .twentyFour, in: .nl) == "15:04")
        #expect(time.formatted(.medium, clock: .twentyFour, in: .en) == "15:04:05")
        #expect(time.formatted(.long, clock: .twentyFour, in: .en) == "15:04:05 GMT+1")
        #expect(time.formatted(.full, clock: .twentyFour, in: .en) == "15:04:05 GMT+01:00")
        #expect(time.formatted(.short, clock: .twelve, in: .ja) == "午後3:04")
        #expect(Unicode.CLDR.timeFormat(.full, clock: .twelve, in: .es).text == "h:mm:ss\u{202F}a (zzzz)")
        #expect(Unicode.CLDR.Time.Cycle.allCases.map(\.clock) == [.twelve, .twelve, .twentyFour, .twentyFour])
    }

    @Test
    func `day periods follow the language's own division of the day`() throws {
        let pattern = try Self.pattern("B")
        func periods(_ tag: IETF.BCP.`47`.Tag) throws -> [String] {
            try [0, 1, 9, 12, 15, 19, 22].map { try Self.time(($0, 0, 0)).formatted(pattern, in: tag) }
        }
        #expect(
            try periods(.en) == [
                "midnight", "in the morning", "in the morning", "noon", "in the afternoon", "in the evening", "at night",
            ]
        )
        #expect(try periods(.nl).first == "middernacht")
        #expect(try periods(.nl)[3] == "’s middags")
        let widths = try Self.pattern("a aaaa aaaaa b bbbbb")
        #expect(try Self.time(Self.noon).formatted(widths, in: .en) == "PM PM p noon n")
        #expect(try Self.time((12, 30, 0)).formatted(widths, in: .en) == "PM PM p PM p")
    }

    @Test
    func `a fraction is cut to its width and joined by the decimal sign`() throws {
        let time = try Self.time((8, 50, 7), nanoseconds: 12_345_678)
        #expect(time.formatted(try Self.pattern("S SSS SSSSSSSSSSS"), in: .en) == "0 012 01234567800")
        #expect(time.formatted(skeleton: "HmsSSS", in: .en) == "08:50:07.012")
        #expect(time.formatted(skeleton: "HmsSSS", in: .nl) == "08:50:07,012")
    }

    @Test
    func `every form of an offset takes its width`() throws {
        let pattern = try Self.pattern("z zzzz v O OOOO|Z ZZZZ ZZZZZ|x xx xxx xxxx xxxxx|X XX XXX XXXX XXXXX")
        let midnight = Self.midnight
        #expect(
            try Self.time(midnight, offset: -480).formatted(pattern, in: .en)
                == "GMT-8 GMT-08:00 GMT-8 GMT-8 GMT-08:00|-0800 GMT-08:00 -08:00|-08 -0800 -08:00 -0800 -08:00|-08 -0800 -08:00 -0800 -08:00"
        )
        #expect(
            try Self.time(midnight, offset: 0).formatted(pattern, in: .en)
                == "GMT+0 GMT+00:00 GMT+0 GMT+0 GMT+00:00|+0000 GMT+00:00 Z|+00 +0000 +00:00 +0000 +00:00|Z Z Z Z Z"
        )
        #expect(try Self.time(midnight, offset: 330).formatted(Self.pattern("x"), in: .en) == "+0530")
        #expect(try Self.time(midnight, offset: -60).formatted(skeleton: "O", in: .fr) == "UTC−1")
    }

    @Test
    func `every generated time pattern is the parse of its text`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for style in Unicode.CLDR.Time.Style.allCases {
                let pattern = Unicode.CLDR.timeFormat(style, in: tag)
                #expect(try Unicode.CLDR.Time.Pattern(pattern.text) == pattern)
                for clock in Unicode.CLDR.Time.Clock.allCases {
                    let chosen = Unicode.CLDR.timeFormat(style, clock: clock, in: tag)
                    #expect(try Unicode.CLDR.Time.Pattern(chosen.text) == chosen)
                    let clocks = chosen.elements.compactMap { element -> Unicode.CLDR.Time.Clock? in
                        if case .field(.hour(let cycle), _) = element { cycle.clock } else { nil }
                    }
                    #expect(clocks == [clock], "\(identifier) \(style)")
                }
            }
        }
    }

    @Test
    func `a field is described by its letter`() {
        for field in Unicode.CLDR.Time.Field.allCases {
            #expect(Unicode.CLDR.Time.Field(letter: field.letter) == field)
        }
        #expect(Unicode.CLDR.Time.Field.allCases.count == 16)
    }
}

extension `Unicode.CLDR.Time Tests` {

    @Test
    func `a language without data of its own takes its parent's`() throws {
        let time = try Self.time((15, 4, 5))
        #expect(time.formatted(.short, in: try IETF.BCP.`47`.Tag("en-XK")) == "3:04\u{202F}PM")
        #expect(time.formatted(skeleton: .jm, in: try IETF.BCP.`47`.Tag("en-XK")) == "15:04")
        #expect(time.formatted(.short, in: try IETF.BCP.`47`.Tag("de-ZZ")) == "15:04")
        #expect(time.formatted(.short, in: try IETF.BCP.`47`.Tag("tlh")) == "15:04")
    }

    @Test
    func `a time without an offset says that the offset is not known`() throws {
        #expect(try Self.time((15, 4, 5)).formatted(.long, in: .nl) == "15:04:05 GMT+?")
    }

    @Test
    func `a time of an hour alone counts from the whole hour`() throws {
        #expect(try ISO.`8601`.`1`.Time(hour: 9).formatted(.medium, in: .nl) == "09:00:00")
    }

    @Test(arguments: ["d", "y HH", "HHH", "mmm", "aaaaaa", "OO", "vv", "zzzzz", "Q"])
    func `fields a time of day cannot fill are refused`(text: String) {
        #expect(throws: Unicode.CLDR.Time.Pattern.Error.self) {
            try Unicode.CLDR.Time.Pattern(text)
        }
    }

    @Test(arguments: ["", "yMd", "hhhh", "HmSSS", "jmzv", "HmsQ", "QHm", "HzS"])
    func `a skeleton the locale does not hold gives nothing`(skeleton: String) throws {
        #expect(Unicode.CLDR.timeFormat(skeleton: Unicode.CLDR.Time.Skeleton(skeleton), in: .en) == nil)
    }
}

extension `Unicode.CLDR.Time Tests` {

    @Test
    func `a language without a name for noon writes the half of the day`() throws {
        #expect(try Self.time(Self.noon).formatted(Self.pattern("b bbbb bbbbb"), in: .nl) == "p.m. p.m. p.m.")
    }

    @Test
    func `a name without a wide form of its own is written the same in the wide form`() throws {
        #expect(try Self.time(Self.noon).formatted(Self.pattern("b bbbb"), in: .en) == "noon noon")
    }

    @Test
    func `a fraction of nine digits is written whole`() throws {
        let time = try Self.time((8, 50, 7), nanoseconds: 123_456_789)
        #expect(time.formatted(try Self.pattern("SSSSSSSS SSSSSSSSS SSSSSSSSSS"), in: .en) == "12345678 123456789 1234567890")
    }

    @Test(arguments: [("en", "h:mm B z"), ("ja", "BK:mm z"), ("hr", "h:mm B (z)"), ("my", "z B h:mm")])
    func `a zone joins a time the locale holds without one`(tag: String, text: String) throws {
        #expect(Unicode.CLDR.timeFormat(skeleton: "Bhmz", in: try IETF.BCP.`47`.Tag(tag))?.text == text)
    }

    @Test(arguments: ["mz", "jmzzzzz", "jmzv", "jSSS"])
    func `a time or a zone the locale does not hold gives nothing`(skeleton: String) {
        #expect(Unicode.CLDR.timeFormat(skeleton: Unicode.CLDR.Time.Skeleton(skeleton), in: .en) == nil)
    }
}

extension `Unicode.CLDR.Time Tests` {

    @Test
    func `a clock the language already has keeps the style's own pattern`() {
        #expect(Unicode.CLDR.timeFormat(.full, clock: .twentyFour, in: .ja).text == "H時mm分ss秒 zzzz")
    }

    @Test
    func `a script without a region prefers its own hour cycle`() throws {
        #expect(Unicode.CLDR.cycle(in: try IETF.BCP.`47`.Tag("zh-Hant")) == .h12)
        #expect(Unicode.CLDR.cycle(in: try IETF.BCP.`47`.Tag("zh-Hans")) == .h23)
    }
}
