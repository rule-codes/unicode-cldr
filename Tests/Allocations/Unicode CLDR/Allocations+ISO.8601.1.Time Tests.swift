#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_8601_1
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `a time in a style makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let time = try ISO.`8601`.`1`.Time(hour: 17, minute: 30, second: 5, nanoseconds: 12_345_678, offset: .utc)
            Self.record("ISO.8601.1.Time.formatted(_:clock:in:)", expected: 30) {
                Benchmark.consume(time.formatted(.full, clock: .twentyFour, in: tag))
            }
        }

        @Test
        func `a time in a pattern makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let time = try ISO.`8601`.`1`.Time(hour: 17, minute: 30, second: 5, nanoseconds: 12_345_678, offset: .utc)
            let pattern = try Unicode.CLDR.Time.Pattern("h:mm:ss.SSS B zzzz XXX")
            Self.record("ISO.8601.1.Time.formatted(_:in:)", expected: 11) {
                Benchmark.consume(time.formatted(pattern, in: tag))
            }
        }

        @Test
        func `a time by skeleton makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let time = try ISO.`8601`.`1`.Time(hour: 17, minute: 30, second: 5, nanoseconds: 12_345_678, offset: .utc)
            Self.record("ISO.8601.1.Time.formatted(skeleton:in:)", expected: 62) {
                Benchmark.consume(time.formatted(skeleton: "jmsSSSz", in: tag))
            }
        }
    }
#endif
