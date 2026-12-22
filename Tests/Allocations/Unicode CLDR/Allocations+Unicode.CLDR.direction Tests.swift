#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `Unicode CLDR direction of a tag`() throws {
            let tag = try IETF.BCP.`47`.Tag("en")
            Self.record("Unicode.CLDR.direction(in:)", expected: 0) {
                Benchmark.consume(Unicode.CLDR.direction(in: tag))
            }
        }
    }
#endif
