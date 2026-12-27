import Testing
import Unicode_CLDR

enum `Unicode.CLDR.List Tests` {}

extension `Unicode.CLDR.List Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.List Tests`.Test.Unit {

    @Test
    func `lists join with the language's words`() {
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .en) == "A, B, and C")
        #expect(Unicode.CLDR.list(["A", "B"], in: .en) == "A and B")
        #expect(Unicode.CLDR.list(["A", "B", "C"], .or, in: .en) == "A, B, or C")
        #expect(Unicode.CLDR.list(["A", "B", "C", "D"], in: .nl) == "A, B, C en D")
        #expect(Unicode.CLDR.list(["A", "B", "C"], .or, in: .nl) == "A, B of C")
        #expect(Unicode.CLDR.list(["A", "B", "C"], .standard, .short, in: .nl) == "A, B & C")
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .de) == "A, B und C")
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .pl) == "A, B i C")
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .ru) == "A, B и C")
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .ar) == "A وB وC")
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: .ja) == "A、B、C")
    }

    @Test
    func `a pattern is the CLDR data of its locale`() {
        let pattern = Unicode.CLDR.listPattern(.standard, in: .nl)
        #expect(pattern == Unicode.CLDR.List.Pattern(start: "{0}, {1}", middle: "{0}, {1}", end: "{0} en {1}", two: "{0} en {1}"))
        #expect(Unicode.CLDR.listPattern(.unit, .narrow, in: .nl).end == "{0}, {1}")
    }
}

extension `Unicode.CLDR.List Tests`.Test.`Edge Case` {

    @Test
    func `short lists use no pattern or the pattern for two`() {
        #expect(Unicode.CLDR.list([String](), in: .en).isEmpty)
        #expect(Unicode.CLDR.list(["A"], in: .en) == "A")
        #expect(Unicode.CLDR.list(["A", "B"], in: .nl) == "A en B")
    }

    @Test
    func `items are put in once and never read as placeholders`() {
        #expect(Unicode.CLDR.list(["{1}", "{0}", "C"], in: .nl) == "{1}, {0} en C")
    }

    @Test
    func `a locale without its own data takes its parent's`() throws {
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: try IETF.BCP.`47`.Tag("en-GB")) == "A, B and C")
        #expect(Unicode.CLDR.list(["A", "B"], in: try IETF.BCP.`47`.Tag("nl-BE")) == "A en B")
    }
}

extension `Unicode.CLDR.List Tests`.Test.`Edge Case` {

    @Test
    func `a language without data takes the pattern of root`() throws {
        #expect(Unicode.CLDR.list(["A", "B", "C"], in: try IETF.BCP.`47`.Tag("tlh")) == "A, B, C")
    }

    @Test
    func `a brace that opens no placeholder is text`() {
        let pattern = Unicode.CLDR.List.Pattern(start: "", middle: "", end: "", two: "{0} {x} {1}")
        #expect(pattern.format(["A", "B"]) == "A {x} B")
    }
}
