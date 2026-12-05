import Testing
import Unicode_CLDR

enum `Unicode.CLDR.Resolution Tests` {}

extension `Unicode.CLDR.Resolution Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.Resolution Tests`.Test.Unit {

    @Test(arguments: [
        ("nl-NL", "nl"),
        ("nl-BE", "nl-BE"),
        ("en-AU", "en-AU"),
        ("en-NL", "en-NL"),
        ("en-XK", "en"),
        ("es-419", "es-419"),
        ("es-MX", "es-MX"),
        ("ca-ES-valencia", "ca-ES-valencia"),
        ("zh", "zh"),
        ("zh-CN", "zh"),
        ("zh-TW", "zh-Hant"),
        ("zh-Hant-HK", "zh-Hant-HK"),
        ("sr-ME", "sr-Latn-ME"),
        ("sr-Latn", "sr-Latn"),
        ("NL-nl", "nl"),
        ("nl-Latn-NL", "nl"),
    ])
    func `tags resolve along CLDR's inheritance chain`(tag: String, identifier: String) throws {
        #expect(Unicode.CLDR.identifier(in: try IETF.BCP.`47`.Tag(tag)) == identifier)
    }

    @Test
    func `every identifier resolves to data equal to its own`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            let resolved = try IETF.BCP.`47`.Tag(Unicode.CLDR.identifier(in: tag))
            #expect(Unicode.CLDR.months(.wide, in: tag) == Unicode.CLDR.months(.wide, in: resolved))
            #expect(Unicode.CLDR.dateFormat(.full, in: tag) == Unicode.CLDR.dateFormat(.full, in: resolved))
            #expect(Unicode.CLDR.symbols(in: tag) == Unicode.CLDR.symbols(in: resolved))
        }
    }
}

extension `Unicode.CLDR.Resolution Tests`.Test.`Edge Case` {

    @Test(arguments: [("iw", "he"), ("in", "id"), ("nb", "no"), ("tl", "fil")])
    func `deprecated and legacy language codes are replaced`(tag: String, identifier: String) throws {
        #expect(Unicode.CLDR.identifier(in: try IETF.BCP.`47`.Tag(tag)) == identifier)
    }

    @Test
    func `extensions and private use are ignored`() throws {
        #expect(Unicode.CLDR.identifier(in: try IETF.BCP.`47`.Tag("nl-NL-u-nu-arab")) == "nl")
        #expect(Unicode.CLDR.identifier(in: try IETF.BCP.`47`.Tag("nl-x-private")) == "nl")
    }
}
