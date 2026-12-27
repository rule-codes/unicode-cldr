extension Unicode.CLDR.Resolution {

    func time(_ style: Unicode.CLDR.Time.Style, _ clock: Unicode.CLDR.Time.Clock?) -> Unicode.CLDR.Time.Pattern {
        let record = record
        let pattern = record.time(style)
        guard let clock, pattern.clock != clock, let other = time(style, on: clock) else {
            return pattern
        }
        return other
    }

    private func time(_ style: Unicode.CLDR.Time.Style, on clock: Unicode.CLDR.Time.Clock) -> Unicode.CLDR.Time.Pattern? {
        let fields =
            switch style {
            case .full: "mszzzz"
            case .long: "msz"
            case .medium: "ms"
            case .short: "m"
            }
        return time(Unicode.CLDR.Time.Skeleton(clock.letter + fields))
    }

    func time(_ skeleton: Unicode.CLDR.Time.Skeleton) -> Unicode.CLDR.Time.Pattern? {
        clock(skeleton.text)
    }

    func clock<Field: Unicode.CLDR.Field>(_ skeleton: String) -> Unicode.CLDR.Pattern<Field>? {
        let text = skeleton.split(separator: "j", omittingEmptySubsequences: false).joined(separator: cycle.clock.letter)
        let base = String(text.prefix { !"SzvOZxX".contains($0) })
        let fraction = text.dropFirst(base.count).prefix { $0 == "S" }
        let zone = String(text.dropFirst(base.count + fraction.count))
        let record = record
        let entries = Unicode.CLDR.Record.entries(Unicode.CLDR.Record.row(record.clocks, of: Unicode.CLDR.Record.clocks))
        let pattern: Unicode.CLDR.Pattern<Field>?
        if let exact = entries[base + zone] {
            pattern = Unicode.CLDR.Record.pattern(exact)
        } else {
            guard let field: Unicode.CLDR.Pattern<Field> = Unicode.CLDR.Record.pattern(zone), field.elements.count == 1 else {
                return nil
            }
            if base.isEmpty {
                pattern = field
            } else if let generic = (zone.count == 4 ? entries[base + "vvvv"] : nil) ?? entries[base + "v"] {
                let marked: Unicode.CLDR.Pattern<Field>? = Unicode.CLDR.Record.pattern(generic)
                pattern = marked?.replacing("v", by: field.elements)
            } else if let plain = entries[base], let time: Unicode.CLDR.Pattern<Field> = Unicode.CLDR.Record.pattern(plain) {
                pattern = Unicode.CLDR.Pattern.filling(record.zone.append, time.elements, field.elements)
            } else {
                pattern = nil
            }
        }
        guard !fraction.isEmpty else {
            return pattern
        }
        return pattern?.adding(fraction: fraction.count, after: record.number.symbols.decimal)
    }

    func joined(
        _ date: Unicode.CLDR.Date.Pattern,
        _ time: Unicode.CLDR.Time.Pattern,
        _ joint: String
    ) -> Unicode.CLDR.DateTime.Pattern {
        let time = time.map(Unicode.CLDR.DateTime.Field.time).elements
        let date = date.map(Unicode.CLDR.DateTime.Field.date).elements
        return Unicode.CLDR.Pattern.filling(joint, time, date)
    }

    func dateTime(
        _ skeleton: Unicode.CLDR.DateTime.Skeleton,
        _ joint: Unicode.CLDR.DateTime.Joint
    ) -> Unicode.CLDR.DateTime.Pattern? {
        let date = skeleton.text.prefix { Unicode.CLDR.Date.Field(letter: $0) != nil }
        let clock = String(skeleton.text.dropFirst(date.count))
        if date.isEmpty || date == "E" && !clock.isEmpty {
            return self.clock(skeleton.text)
        }
        let record = record
        guard let day = record.skeleton(Unicode.CLDR.Date.Skeleton(String(date))) else {
            return nil
        }
        if clock.isEmpty {
            return day.map(Unicode.CLDR.DateTime.Field.date)
        }
        guard let time = time(Unicode.CLDR.Time.Skeleton(clock)) else {
            return nil
        }
        let months = date.count { $0 == "M" }
        let style: Unicode.CLDR.Date.Style =
            if months >= 4 {
                date.contains("E") ? .full : .long
            } else {
                months == 3 ? .medium : .short
            }
        return joined(day, time, record.joint(joint, style))
    }
}
