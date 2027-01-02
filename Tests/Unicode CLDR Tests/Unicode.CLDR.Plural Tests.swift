import Testing
import Unicode_CLDR
import Unicode_CLDR_Test_Support

enum `Unicode.CLDR.Plural Tests` {}

extension `Unicode.CLDR.Plural Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.CLDR.Plural Tests`.Test.Unit {

    @Test(arguments: [Unicode.CLDR.Plural.Kind.cardinal, .ordinal])
    func `every sample in CLDR selects its category`(kind: Unicode.CLDR.Plural.Kind) throws {
        let block = kind == .cardinal ? `Unicode.CLDR.Plural.Samples`.cardinal : `Unicode.CLDR.Plural.Samples`.ordinal
        var count = 0
        for line in block.split(separator: "\n") {
            let fields = line.split(separator: " ")
            let tag = try IETF.BCP.`47`.Tag(fields[0])
            for value in fields.dropFirst(2) {
                let category = Unicode.CLDR.plural(try Unicode.CLDR.Plural.Operands(value), kind, in: tag)
                #expect(category.rawValue == fields[1], "\(fields[0]) \(value)")
                count += 1
            }
        }
        #expect(count == (kind == .cardinal ? 12_499 : 2_732))
    }

    @Test
    func `every generated rule is the parse of its source`() throws {
        for identifier in Unicode.CLDR.identifiers {
            let tag = try IETF.BCP.`47`.Tag(identifier)
            for kind in Unicode.CLDR.Plural.Kind.allCases {
                for rule in Unicode.CLDR.pluralRules(kind, in: tag).rules {
                    #expect(try Unicode.CLDR.Plural.Rule(rule.category, parsing: rule.source) == rule)
                }
            }
        }
    }

    @Test
    func `a language takes a decimal's ordinal`() throws {
        #expect(Unicode.CLDR.Plural.en.ordinal(try Unicode.CLDR.Number.Decimal("2")) == .two)
    }

    @Test
    func `a rule that stops short names what it expected`() {
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.expectedComparison("")) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "n")
        }
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.expectedNumber("")) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "n %")
        }
    }

    @Test
    func `cardinals and ordinals differ`() throws {
        #expect(Unicode.CLDR.plural(1, in: .en) == .one)
        #expect(Unicode.CLDR.plural(2, in: .en) == .other)
        #expect(Unicode.CLDR.plural(1, .ordinal, in: .en) == .one)
        #expect(Unicode.CLDR.plural(2, .ordinal, in: .en) == .two)
        #expect(Unicode.CLDR.plural(3, .ordinal, in: .en) == .few)
        #expect(Unicode.CLDR.plural(11, .ordinal, in: .en) == .other)
        #expect(Unicode.CLDR.plural(21, in: .ru) == .one)
        #expect(Unicode.CLDR.plural(22, in: .ru) == .few)
        #expect(Unicode.CLDR.plural(25, in: .ru) == .many)
        #expect(Unicode.CLDR.pluralRules(in: .ar).categories == [.zero, .one, .two, .few, .many, .other])
    }

    @Test
    func `visible fraction digits count`() throws {
        #expect(Unicode.CLDR.plural(try Unicode.CLDR.Number.Decimal("1"), in: .en) == .one)
        #expect(Unicode.CLDR.plural(try Unicode.CLDR.Number.Decimal("1.0"), in: .en) == .other)
        #expect(Unicode.CLDR.plural(try Unicode.CLDR.Number.Decimal("1.5"), in: .fr) == .one)
        #expect(Unicode.CLDR.plural(try Unicode.CLDR.Number.Decimal("2.0"), in: .fr) == .other)
    }

    @Test
    func `operands follow the definitions of TR35`() throws {
        let operands = try Unicode.CLDR.Plural.Operands("-1.230")
        #expect(operands.value(.n) == 1)
        #expect(operands.value(.i) == 1)
        #expect(operands.value(.v) == 3)
        #expect(operands.value(.w) == 2)
        #expect(operands.value(.f) == 230)
        #expect(operands.value(.t) == 23)
        #expect(operands.value(.c) == 0)
        let compact = try Unicode.CLDR.Plural.Operands("1.2c3")
        #expect(compact.value(.i) == 1200)
        #expect(compact.value(.v) == 0)
        #expect(compact.value(.e) == 3)
    }
}

extension `Unicode.CLDR.Plural Tests` {

    static func matches<Cardinal, Ordinal>(_ language: Unicode.CLDR.Plural.Language<Cardinal, Ordinal>) -> Bool {
        Set(Cardinal.allCases.map(\.category)) == Set(language.rules(.cardinal).categories)
            && Set(Ordinal.allCases.map(\.category)) == Set(language.rules(.ordinal).categories)
    }
}

extension `Unicode.CLDR.Plural Tests`.Test.Unit {

    @Test
    func `each language's types hold exactly the categories of its rules`() {
        for language in `Unicode.CLDR.Plural Tests`.languages {
            #expect(language.matches, "\(language.identifier)")
        }
        #expect(`Unicode.CLDR.Plural Tests`.languages.count == 225)
    }

    @Test
    func `a language's type agrees with the six-category call`() throws {
        for count in 0...1_000 {
            #expect(Unicode.CLDR.Plural.pl.cardinal(count).category == Unicode.CLDR.plural(count, in: .pl))
            #expect(Unicode.CLDR.Plural.en.ordinal(count).category == Unicode.CLDR.plural(count, .ordinal, in: .en))
        }
    }

    @Test
    func `Dutch has one and other`() throws {
        func text(_ count: Int) -> String {
            switch Unicode.CLDR.Plural.nl.cardinal(count) {
            case .one: "\(count) bestand"
            case .other: "\(count) bestanden"
            }
        }
        #expect(text(0) == "0 bestanden")
        #expect(text(1) == "1 bestand")
        #expect(text(2) == "2 bestanden")
        #expect(Unicode.CLDR.Plural.nl.cardinal(try Unicode.CLDR.Number.Decimal("1.0")) == .other)
        #expect(Unicode.CLDR.Plural.OneOther.allCases == [.one, .other])
        #expect(Unicode.CLDR.Plural.nl.ordinal(1) == Unicode.CLDR.Plural.Other.other)
    }

    @Test
    func `English ordinals have one, two, few and other`() {
        func suffix(_ count: Int) -> String {
            switch Unicode.CLDR.Plural.en.ordinal(count) {
            case .one: "st"
            case .two: "nd"
            case .few: "rd"
            case .other: "th"
            }
        }
        #expect(
            [1, 2, 3, 4, 11, 12, 13, 21, 22, 23, 101].map { "\($0)\(suffix($0))" } == [
                "1st", "2nd", "3rd", "4th", "11th", "12th", "13th", "21st", "22nd", "23rd", "101st",
            ]
        )
        #expect(Unicode.CLDR.Plural.en.cardinal(1) == .one)
        #expect(Unicode.CLDR.Plural.en.cardinal(2) == .other)
    }

    @Test
    func `Polish and Russian have one, few, many and other`() throws {
        func polish(_ count: Int) -> String {
            switch Unicode.CLDR.Plural.pl.cardinal(count) {
            case .one: "plik"
            case .few: "pliki"
            case .many: "plików"
            case .other: "pliku"
            }
        }
        #expect([1, 2, 5, 12, 22, 25].map(polish) == ["plik", "pliki", "plików", "plików", "pliki", "plików"])
        #expect(polish(0) == "plików")
        #expect(Unicode.CLDR.Plural.pl.cardinal(try Unicode.CLDR.Number.Decimal("1.5")) == .other)
        func russian(_ count: Int) -> String {
            switch Unicode.CLDR.Plural.ru.cardinal(count) {
            case .one: "файл"
            case .few: "файла"
            case .many: "файлов"
            case .other: "файла"
            }
        }
        #expect([1, 2, 5, 11, 21, 22, 25, 111].map(russian) == ["файл", "файла", "файлов", "файлов", "файл", "файла", "файлов", "файлов"])
        #expect(Unicode.CLDR.Plural.ru.cardinal(try Unicode.CLDR.Number.Decimal("1.5")) == .other)
    }

    @Test
    func `Arabic has all six categories`() {
        let categories: [Unicode.CLDR.Plural.ZeroOneTwoFewManyOther] = [0, 1, 2, 3, 11, 100].map(Unicode.CLDR.Plural.ar.cardinal)
        #expect(categories == [.zero, .one, .two, .few, .many, .other])
        #expect(categories.map(\.category) == Unicode.CLDR.Plural.Category.allCases)
        #expect(Unicode.CLDR.Plural.ar.ordinal(3) == .other)
    }
}

extension `Unicode.CLDR.Plural Tests`.Test.`Edge Case` {

    @Test
    func `rules outside the equality syntax are refused`() {
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.expectedComparison("is")) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "n is 1")
        }
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.expectedOperand("x")) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "x = 1")
        }
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.invalidRange("5..2")) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "n = 5..2")
        }
        #expect(throws: Unicode.CLDR.Plural.Rule.Error.unexpectedEnd) {
            try Unicode.CLDR.Plural.Rule(.one, parsing: "n = 1 and")
        }
    }

    @Test
    func `doubles are read in their shortest form`() throws {
        #expect(Unicode.CLDR.plural(try #require(Unicode.CLDR.Number.Decimal(1.0)), in: .en) == .one)
        #expect(Unicode.CLDR.plural(try #require(Unicode.CLDR.Number.Decimal(1.5)), in: .en) == .other)
    }

    @Test
    func `integers beyond seventeen digits keep their low digits`() {
        #expect(Unicode.CLDR.plural(UInt64(1_000_000_000_000_000_001), in: .en) == .other)
        #expect(Unicode.CLDR.plural(UInt64(1_000_000_000_000_000_000), in: .fr) == .many)
    }

    @Test
    func `a category outside a type's set is refused`() {
        #expect(Unicode.CLDR.Plural.OneOther(.few) == nil)
        #expect(Unicode.CLDR.Plural.OneOther(.one) == .one)
        #expect(Unicode.CLDR.Plural.Other(.one) == nil)
    }
}

extension `Unicode.CLDR.Plural Tests`.Test.`Edge Case` {

    @Test
    func `a rule without a condition has none`() throws {
        #expect(try Unicode.CLDR.Plural.Rule(.other, parsing: " \t").condition.isEmpty)
    }

    @Test(arguments: [
        ("n ! 1", Unicode.CLDR.Plural.Rule.Error.expectedComparison("!")),
        ("n =", .unexpectedEnd),
        ("n = 1 but", .unexpected("but")),
        ("nn = 1", .expectedOperand("nn")),
        ("n = 1234567890123456789", .expectedNumber("1234567890123456789")),
    ])
    func `a malformed rule names its fault`(text: String, error: Unicode.CLDR.Plural.Rule.Error) {
        #expect(throws: error) { try Unicode.CLDR.Plural.Rule(.one, parsing: text) }
    }

    @Test
    func `a rule reads eighteen digits, a range of one and any spacing`() throws {
        let rule = try Unicode.CLDR.Plural.Rule(.one, parsing: "n\t! = 2..2,123456789012345678")
        #expect(rule.condition == [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [2...2, 123_456_789_012_345_678...123_456_789_012_345_678])]])
    }

    @Test
    func `a modulus reaches the whole range of a count`() {
        let relation = Unicode.CLDR.Plural.Relation(.i, modulus: .max, .in, [5...5])
        #expect(relation.holds(for: Unicode.CLDR.Plural.Operands(5)))
        #expect(!relation.holds(for: Unicode.CLDR.Plural.Operands(6)))
        #expect(Unicode.CLDR.Plural.Relation(.i, modulus: 0, .in, [5...5]).holds(for: Unicode.CLDR.Plural.Operands(5)))
        #expect(Unicode.CLDR.Plural.Relation(.i, modulus: 1, .in, [0...0]).holds(for: Unicode.CLDR.Plural.Operands(5)))
    }

    @Test
    func `a compact exponent has one or two digits`() throws {
        #expect(try Unicode.CLDR.Plural.Operands("1c12").value(.i) == 1_000_000_000_000)
        #expect(try Unicode.CLDR.Plural.Operands("1c0").value(.e) == 0)
        for text in ["1c100", "1c-5", "1c1.5"] {
            #expect(throws: Unicode.CLDR.Number.Decimal.Error.exponentOutOfRange) { try Unicode.CLDR.Plural.Operands(text) }
        }
    }

    @Test
    func `an operand past its cap keeps the cap and its low digits`() throws {
        #expect(try Unicode.CLDR.Plural.Operands("99999999999999999").value(.i) == 99_999_999_999_999_999)
        #expect(try Unicode.CLDR.Plural.Operands("100000000000000000").value(.i) == 100_000_000_000_000_000)
        #expect(try Unicode.CLDR.Plural.Operands("999999999999999999").value(.i) == 199_999_999_999_999_999)
    }
}

extension `Unicode.CLDR.Plural Tests`.Test.Unit {

    @Test
    func `a plural of a language is named by its category`() {
        #expect(Unicode.CLDR.Plural.OneOther.allCases.allSatisfy { Unicode.CLDR.Plural.Laws.naming($0) })
        for category in Unicode.CLDR.Plural.Category.allCases {
            #expect(Unicode.CLDR.Plural.Laws.selection(category, as: Unicode.CLDR.Plural.OneOther.self))
        }
        #expect(Unicode.CLDR.Plural.Laws.remainder(as: Unicode.CLDR.Plural.OneOther.self))
    }
}
