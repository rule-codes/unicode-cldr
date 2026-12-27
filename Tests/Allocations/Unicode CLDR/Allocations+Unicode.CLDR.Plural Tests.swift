#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `the category of operands makes its counted allocations`() {
            let operands = Unicode.CLDR.Plural.Operands(25)
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.plural(_: Plural.Operands, _: Plural.Kind, in: IETF.BCP.`47`.Tag)", expected: 5) {
                Benchmark.consume(Unicode.CLDR.plural(operands, in: tag))
            }
        }

        @Test
        func `the category of a decimal makes its counted allocations`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.plural(_: Number.Decimal, _: Plural.Kind, in: IETF.BCP.`47`.Tag)", expected: 5) {
                Benchmark.consume(Unicode.CLDR.plural(value, in: tag))
            }
        }

        @Test
        func `the operands of a decimal allocate nothing`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Plural.Operands.init(_:exponent:)", expected: 0) {
                Benchmark.consume(Unicode.CLDR.Plural.Operands(value))
            }
        }

        @Test
        func `the value of an operand allocates nothing`() {
            let operands = Unicode.CLDR.Plural.Operands(25)
            Self.record("Unicode.CLDR.Plural.Operands.value(_:)", expected: 0) {
                Benchmark.consume(operands.value(.n))
            }
        }

        @Test
        func `a relation tested allocates nothing`() {
            let operands = Unicode.CLDR.Plural.Operands(25)
            let relation = Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [5...9])
            Self.record("Unicode.CLDR.Plural.Relation.holds(for:)", expected: 0) {
                Benchmark.consume(relation.holds(for: operands))
            }
        }

        @Test
        func `a rule tested allocates nothing`() throws {
            let operands = Unicode.CLDR.Plural.Operands(25)
            let rule = try Unicode.CLDR.Plural.Rule(.many, parsing: "n % 10 = 5..9")
            Self.record("Unicode.CLDR.Plural.Rule.holds(for:)", expected: 0) {
                Benchmark.consume(rule.holds(for: operands))
            }
        }

        @Test
        func `rules made of an array allocate nothing`() throws {
            let rules = [try Unicode.CLDR.Plural.Rule(.many, parsing: "n % 10 = 5..9")]
            Self.record("Unicode.CLDR.Plural.Rules.init(_:)", expected: 0) {
                Benchmark.consume(Unicode.CLDR.Plural.Rules(rules))
            }
        }

        @Test
        func `the category that rules pick allocates nothing`() throws {
            let operands = Unicode.CLDR.Plural.Operands(25)
            let rules = Unicode.CLDR.Plural.Rules([try Unicode.CLDR.Plural.Rule(.many, parsing: "n % 10 = 5..9")])
            Self.record("Unicode.CLDR.Plural.Rules.category(for:)", expected: 0) {
                Benchmark.consume(rules.category(for: operands))
            }
        }
    }
#endif
