#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `the rules of a language allocate nothing`() {
            let language = Unicode.CLDR.Plural.pl
            Self.record("Unicode.CLDR.Plural.Language.rules(_:)", expected: 0) {
                Benchmark.consume(language.rules(.cardinal))
            }
        }

        @Test
        func `a language's cardinal of operands allocates nothing`() {
            let language = Unicode.CLDR.Plural.pl
            let operands = Unicode.CLDR.Plural.Operands(25)
            Self.record("Unicode.CLDR.Plural.Language.cardinal(_: Unicode.CLDR.Plural.Operands)", expected: 0) {
                Benchmark.consume(language.cardinal(operands))
            }
        }

        @Test
        func `a language's cardinal of an integer allocates nothing`() {
            let language = Unicode.CLDR.Plural.pl
            Self.record("Unicode.CLDR.Plural.Language.cardinal(_: some BinaryInteger)", expected: 0) {
                Benchmark.consume(language.cardinal(25))
            }
        }

        @Test
        func `a language's cardinal of a decimal allocates nothing`() throws {
            let language = Unicode.CLDR.Plural.pl
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Plural.Language.cardinal(_: Unicode.CLDR.Number.Decimal)", expected: 0) {
                Benchmark.consume(language.cardinal(value))
            }
        }

        @Test
        func `a language's ordinal of operands allocates nothing`() {
            let language = Unicode.CLDR.Plural.pl
            let operands = Unicode.CLDR.Plural.Operands(25)
            Self.record("Unicode.CLDR.Plural.Language.ordinal(_: Unicode.CLDR.Plural.Operands)", expected: 0) {
                Benchmark.consume(language.ordinal(operands))
            }
        }

        @Test
        func `a language's ordinal of an integer allocates nothing`() {
            let language = Unicode.CLDR.Plural.pl
            Self.record("Unicode.CLDR.Plural.Language.ordinal(_: some BinaryInteger)", expected: 0) {
                Benchmark.consume(language.ordinal(25))
            }
        }

        @Test
        func `a language's ordinal of a decimal allocates nothing`() throws {
            let language = Unicode.CLDR.Plural.pl
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Plural.Language.ordinal(_: Unicode.CLDR.Number.Decimal)", expected: 0) {
                Benchmark.consume(language.ordinal(value))
            }
        }
    }
#endif
