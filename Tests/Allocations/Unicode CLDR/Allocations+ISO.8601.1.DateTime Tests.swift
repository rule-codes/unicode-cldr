#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_8601_1
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `a date and time in two styles makes its counted allocations`() throws {
            let value = try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 25, hour: 17, minute: 30)
            let tag = IETF.RFC.`5646`.Tag.aa
            Self.record("ISO.8601.1.DateTime.formatted(_:_:clock:joint:in:)", expected: 15) {
                Benchmark.consume(value.formatted(.long, .short, in: tag))
            }
        }

        @Test
        func `a date and time by skeleton makes its counted allocations`() throws {
            let value = try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 25, hour: 17, minute: 30)
            let tag = IETF.RFC.`5646`.Tag.aa
            Self.record("ISO.8601.1.DateTime.formatted(skeleton:joint:in:)", expected: 35) {
                Benchmark.consume(value.formatted(skeleton: "yMMMdjm", in: tag))
            }
        }

        @Test
        func `a date and time in a pattern makes its counted allocations`() throws {
            let value = try ISO.`8601`.`1`.DateTime(year: 2026, month: 12, day: 25, hour: 17, minute: 30)
            let tag = IETF.RFC.`5646`.Tag.en
            let pattern = try Unicode.CLDR.DateTime.Pattern("EEEE d MMMM y HH:mm XXX")
            Self.record("ISO.8601.1.DateTime.formatted(_:in:)", expected: 1) {
                Benchmark.consume(value.formatted(pattern, in: tag))
            }
        }
    }
#endif
