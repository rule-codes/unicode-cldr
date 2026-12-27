#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_8601_1
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `a date in a style makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 25)
            Self.record("ISO.8601.1.CalendarDate.formatted(_: Unicode.CLDR.Date.Style, in: IETF.BCP.`47`.Tag)", expected: 1) {
                Benchmark.consume(date.formatted(.long, in: tag))
            }
        }

        @Test
        func `a date in a pattern makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 25)
            let pattern = try Unicode.CLDR.Date.Pattern("EEEE d MMMM y G")
            Self.record("ISO.8601.1.CalendarDate.formatted(_: Unicode.CLDR.Date.Pattern, in: IETF.BCP.`47`.Tag)", expected: 1) {
                Benchmark.consume(date.formatted(pattern, in: tag))
            }
        }

        @Test
        func `a date by skeleton makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 25)
            Self.record("ISO.8601.1.CalendarDate.formatted(skeleton:in:)", expected: 10) {
                Benchmark.consume(date.formatted(skeleton: .yMMMd, in: tag))
            }
        }

        @Test
        func `an interval of dates makes its counted allocations`() throws {
            let tag = IETF.RFC.`5646`.Tag.en
            let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 25)
            let end = try ISO.`8601`.`1`.CalendarDate(year: 2027, month: 1, day: 2)
            Self.record("ISO.8601.1.CalendarDate.formatted(through:skeleton:in:)", expected: 67) {
                Benchmark.consume(date.formatted(through: end, skeleton: .yMMMd, in: tag))
            }
        }

        @Test
        func `the month of a date allocates nothing`() throws {
            let date = try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 12, day: 25)
            Self.record("Unicode.CLDR.Month.init(_:)", expected: 0) {
                Benchmark.consume(Unicode.CLDR.Month(date))
            }
        }
    }
#endif
