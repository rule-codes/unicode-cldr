#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import Testing
    import Unicode_CLDR

    extension Allocations {
        @Test
        func `a date pattern by skeleton makes its counted allocations`() {
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.dateFormat(skeleton:in:)", expected: 10) {
                Benchmark.consume(Unicode.CLDR.dateFormat(skeleton: .MMMM, in: tag))
            }
        }

        @Test
        func `a date and time pattern in two styles makes its counted allocations`() {
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.dateTimeFormat(_:_:clock:joint:in:)", expected: 17) {
                Benchmark.consume(Unicode.CLDR.dateTimeFormat(.long, .short, in: tag))
            }
        }

        @Test
        func `a date and time pattern by skeleton makes its counted allocations`() {
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.dateTimeFormat(skeleton:joint:in:)", expected: 38) {
                Benchmark.consume(Unicode.CLDR.dateTimeFormat(skeleton: "yMMMdjm", in: tag))
            }
        }

        @Test
        func `a time pattern in a style makes its counted allocations`() {
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.timeFormat(_:clock:in:)", expected: 29) {
                Benchmark.consume(Unicode.CLDR.timeFormat(.full, clock: .twentyFour, in: tag))
            }
        }

        @Test
        func `a time pattern by skeleton makes its counted allocations`() {
            let tag = IETF.RFC.`5646`.Tag.en
            Self.record("Unicode.CLDR.timeFormat(skeleton:in:)", expected: 21) {
                Benchmark.consume(Unicode.CLDR.timeFormat(skeleton: "Bhmz", in: tag))
            }
        }

        @Test
        func `a pattern describes itself without an allocation`() {
            let tag = IETF.RFC.`5646`.Tag.en
            let pattern = Unicode.CLDR.dateFormat(.long, in: tag)
            Self.record("Unicode.CLDR.Pattern.description", expected: 0) {
                Benchmark.consume(pattern.description)
            }
        }

        @Test
        func `a release describes itself in its counted allocations`() {
            Self.record("Unicode.CLDR.Release.description", expected: 0) {
                Benchmark.consume(Unicode.CLDR.version.description)
            }
        }
    }
#endif
