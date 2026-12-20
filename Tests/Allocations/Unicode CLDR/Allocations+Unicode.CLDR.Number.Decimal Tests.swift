#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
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
    }
#endif
