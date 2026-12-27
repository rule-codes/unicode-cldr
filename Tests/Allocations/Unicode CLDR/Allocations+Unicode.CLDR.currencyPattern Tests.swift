#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `a currency pattern allocates nothing`() {
            let tag = IETF.RFC.`5646`.Tag.aa
            Self.record("Unicode.CLDR.currencyPattern(in:)", expected: 0) {
                Benchmark.consume(Unicode.CLDR.currencyPattern(in: tag))
            }
        }
    }
#endif
