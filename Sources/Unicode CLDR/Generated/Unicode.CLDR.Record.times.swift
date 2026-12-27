extension Unicode.CLDR.Record {

    static let times: [Unicode.CLDR.Date.Styles<Unicode.CLDR.Time.Pattern>] = [
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss zzzz",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss z",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a zzzz",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1), .literal(" "),
                    .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a z",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1), .literal(" "),
                    .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a",
                elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "h:mm\u{202F}a", elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal("\u{202F}"), .field(.period(.half), 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss a zzzz",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1), .literal(" "), .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss a z",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1), .literal(" "), .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss a",
                elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "h:mm a", elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(" "), .field(.period(.half), 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss zzzz",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "a h.mm.ss zzzz",
                elements: [
                    .field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "a h.mm.ss z",
                elements: [
                    .field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "a h.mm.ss",
                elements: [.field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "a h.mm", elements: [.field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("."), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss, zzzz",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(", "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss z",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss 'ч'. zzzz",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ч. "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss 'ч'. z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ч. "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss (zzzz)",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 4), .literal(")")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss, zzzz",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(", "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss (zzzz)",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 4), .literal(")")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss (z)",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 1), .literal(")")]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH.mm.ss zzzz",
                elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH.mm.ss z",
                elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH.mm.ss", elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH.mm", elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H.mm.ss zzzz",
                elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H.mm.ss z",
                elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H.mm.ss", elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H.mm", elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss (zzzz)",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 4), .literal(")")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss (z)",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 1), .literal(")")]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H 'h' mm 'min' ss 's' zzzz",
                elements: [.field(.hour(.h23), 1), .literal(" h "), .field(.minute, 2), .literal(" min "), .field(.second, 2), .literal(" s "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss z",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH 'h' mm 'min' ss 's' zzzz",
                elements: [.field(.hour(.h23), 2), .literal(" h "), .field(.minute, 2), .literal(" min "), .field(.second, 2), .literal(" s "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH 'h' mm 'min' ss 's' z",
                elements: [.field(.hour(.h23), 2), .literal(" h "), .field(.minute, 2), .literal(" min "), .field(.second, 2), .literal(" s "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "HH 'h' mm 'min' ss 's'",
                elements: [.field(.hour(.h23), 2), .literal(" h "), .field(.minute, 2), .literal(" min "), .field(.second, 2), .literal(" s")]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "HH 'h' mm", elements: [.field(.hour(.h23), 2), .literal(" h "), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH.mm:ss 'h' zzzz",
                elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" h "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss z",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "hh:mm:ss a zzzz",
                elements: [
                    .field(.hour(.h12), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1), .literal(" "), .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "hh:mm:ss a z",
                elements: [
                    .field(.hour(.h12), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1), .literal(" "), .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "hh:mm:ss a",
                elements: [.field(.hour(.h12), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "hh:mm a", elements: [.field(.hour(.h12), 2), .literal(":"), .field(.minute, 2), .literal(" "), .field(.period(.half), 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss (zzzz)",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 4), .literal(")")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss z",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss zzzz",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm 'hodź'.", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(" hodź.")])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H時mm分ss秒 zzzz",
                elements: [.field(.hour(.h23), 1), .literal("時"), .field(.minute, 2), .literal("分"), .field(.second, 2), .literal("秒 "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "a h시 m분 s초 zzzz",
                elements: [
                    .field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("시 "), .field(.minute, 1), .literal("분 "), .field(.second, 1), .literal("초 "),
                    .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "a h시 m분 s초 z",
                elements: [
                    .field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal("시 "), .field(.minute, 1), .literal("분 "), .field(.second, 1), .literal("초 "),
                    .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "a h:mm:ss",
                elements: [.field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "a h:mm", elements: [.field(.period(.half), 1), .literal(" "), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "zzzz HH:mm:ss",
                elements: [.field(.zone(.specific), 4), .literal(" "), .field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "z HH:mm:ss",
                elements: [.field(.zone(.specific), 1), .literal(" "), .field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H ໂມງ m ນາທີ ss ວິນາທີ zzzz",
                elements: [.field(.hour(.h23), 1), .literal(" ໂມງ "), .field(.minute, 1), .literal(" ນາທີ "), .field(.second, 2), .literal(" ວິນາທີ "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H ໂມງ m ນາທີ ss ວິນາທີ z",
                elements: [.field(.hour(.h23), 1), .literal(" ໂມງ "), .field(.minute, 1), .literal(" ນາທີ "), .field(.second, 2), .literal(" ວິນາທີ "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "zzzz h:mm:ss a",
                elements: [
                    .field(.zone(.specific), 4), .literal(" "), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "z h:mm:ss a",
                elements: [
                    .field(.zone(.specific), 1), .literal(" "), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss a",
                elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.period(.half), 1)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "h:mm a", elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(" "), .field(.period(.half), 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "zzzz HH:mm:ss",
                elements: [.field(.zone(.specific), 4), .literal(" "), .field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "z HH:mm:ss",
                elements: [.field(.zone(.specific), 1), .literal(" "), .field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:mm:ss", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:mm", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss zzzz",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a, zzzz",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1), .literal(", "),
                    .field(.zone(.specific), 4),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a, z",
                elements: [
                    .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1), .literal(", "),
                    .field(.zone(.specific), 1),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "h:mm:ss\u{202F}a",
                elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal("\u{202F}"), .field(.period(.half), 1)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "h:mm\u{202F}a", elements: [.field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal("\u{202F}"), .field(.period(.half), 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH.mm.ss zzzz",
                elements: [.field(.hour(.h23), 2), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H.mm.ss z",
                elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H.mm.ss", elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2), .literal("."), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "H.mm", elements: [.field(.hour(.h23), 1), .literal("."), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H นาฬิกา mm นาที ss วินาที zzzz",
                elements: [.field(.hour(.h23), 1), .literal(" นาฬิกา "), .field(.minute, 2), .literal(" นาที "), .field(.second, 2), .literal(" วินาที "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H นาฬิกา mm นาที ss วินาที z",
                elements: [.field(.hour(.h23), 1), .literal(" นาฬิกา "), .field(.minute, 2), .literal(" นาที "), .field(.second, 2), .literal(" วินาที "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm น.", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(" น.")])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss (zzzz)",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 4), .literal(")")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss (z)",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ("), .field(.zone(.specific), 1), .literal(")")]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss zzzz",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 4)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "H:mm:ss z",
                elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" "), .field(.zone(.specific), 1)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "H:m:s", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 1), .literal(":"), .field(.second, 1)]),
            short: Unicode.CLDR.Time.Pattern(text: "H:m", elements: [.field(.hour(.h23), 1), .literal(":"), .field(.minute, 1)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "ah:mm:ss [zzzz]",
                elements: [
                    .field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 4), .literal("]"),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "ah:mm:ss [z]",
                elements: [
                    .field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 1), .literal("]"),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "ah:mm:ss", elements: [.field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "ah:mm", elements: [.field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss [zzzz]",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 4), .literal("]")]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "HH:mm:ss [z]",
                elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 1), .literal("]")]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "HH:mm:ss", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "HH:mm", elements: [.field(.hour(.h23), 2), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "zzzz ah:mm:ss",
                elements: [.field(.zone(.specific), 4), .literal(" "), .field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "z ah:mm:ss",
                elements: [.field(.zone(.specific), 1), .literal(" "), .field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            medium: Unicode.CLDR.Time.Pattern(text: "ah:mm:ss", elements: [.field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]),
            short: Unicode.CLDR.Time.Pattern(text: "ah:mm", elements: [.field(.period(.half), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2)])
        ),
        Unicode.CLDR.Date.Styles(
            full: Unicode.CLDR.Time.Pattern(
                text: "Bh:mm:ss [zzzz]",
                elements: [
                    .field(.period(.flexible), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 4),
                    .literal("]"),
                ]
            ),
            long: Unicode.CLDR.Time.Pattern(
                text: "Bh:mm:ss [z]",
                elements: [
                    .field(.period(.flexible), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2), .literal(" ["), .field(.zone(.specific), 1),
                    .literal("]"),
                ]
            ),
            medium: Unicode.CLDR.Time.Pattern(
                text: "Bh:mm:ss",
                elements: [.field(.period(.flexible), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2), .literal(":"), .field(.second, 2)]
            ),
            short: Unicode.CLDR.Time.Pattern(text: "Bh:mm", elements: [.field(.period(.flexible), 1), .field(.hour(.h12), 1), .literal(":"), .field(.minute, 2)])
        ),
    ]
}
