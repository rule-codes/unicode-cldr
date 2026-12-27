#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_4217
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `Unicode CLDR Number Decimal init from a Double`() {
            let value = 1.5
            Self.record("Unicode.CLDR.Number.Decimal.init(_: Double)", expected: 1) {
                Benchmark.consume(Unicode.CLDR.Number.Decimal(value))
            }
        }

        @Test
        func `a decimal as text makes its counted allocations`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Number.Decimal.description", expected: 5) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `two decimals added allocate nothing`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let other = try Unicode.CLDR.Number.Decimal("98.76")
            Self.record("Unicode.CLDR.Number.Decimal.adding(_: Unicode.CLDR.Number.Decimal)", expected: 0) {
                Benchmark.consume(value.adding(other))
            }
        }

        @Test
        func `a decimal and an integer added allocate nothing`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Number.Decimal.adding(_: some BinaryInteger)", expected: 0) {
                Benchmark.consume(value.adding(98))
            }
        }

        @Test
        func `a decimal formatted as an amount makes its counted allocations`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            let euro = try ISO.`4217`.Code("EUR")
            Self.record("Unicode.CLDR.Number.Decimal.formatted(currency:_:in:)", expected: 2) {
                Benchmark.consume(value.formatted(currency: euro, in: tag))
            }
        }

        @Test
        func `the parts of an amount make its counted allocations`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            let euro = try ISO.`4217`.Code("EUR")
            Self.record("Unicode.CLDR.Number.Decimal.formattedParts(currency:_:in:)", expected: 2) {
                Benchmark.consume(value.formattedParts(currency: euro, in: tag))
            }
        }

        @Test
        func `a decimal rounded allocates nothing`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.Number.Decimal.rounded(_:in:)", expected: 0) {
                Benchmark.consume(value.rounded(.decimal, in: tag))
            }
        }

        @Test
        func `a decimal formatted makes one allocation`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.Number.Decimal.formatted(_:in:)", expected: 1) {
                Benchmark.consume(value.formatted(.decimal, in: tag))
            }
        }

        @Test
        func `the parts of a decimal make one allocation`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.Number.Decimal.formattedParts(_:in:)", expected: 1) {
                Benchmark.consume(value.formattedParts(.decimal, in: tag))
            }
        }

        @Test
        func `a decimal asked for zero allocates nothing`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Number.Decimal.isZero", expected: 0) {
                Benchmark.consume(value.isZero)
            }
        }

        @Test
        func `the integer digits of a decimal make one allocation`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Number.Decimal.integerDigits", expected: 1) {
                Benchmark.consume(value.integerDigits)
            }
        }

        @Test
        func `the fraction digits of a decimal make one allocation`() throws {
            let value = try Unicode.CLDR.Number.Decimal("-1234.5678")
            Self.record("Unicode.CLDR.Number.Decimal.fractionDigits", expected: 1) {
                Benchmark.consume(value.fractionDigits)
            }
        }
    }
#endif
