extension Unicode.CLDR.Record {

    var zone: Unicode.CLDR.Time.Zone.Data {
        Self.row(zones, of: Self.zones)
    }

    func joint(_ joint: Unicode.CLDR.DateTime.Joint, _ style: Unicode.CLDR.Date.Style) -> String {
        let kinds = Self.row(joints, of: Self.joints)
        return joint == .atTime ? kinds[0][style] : kinds[1][style]
    }

    func period(_ period: Unicode.CLDR.Time.Period, at reading: Unicode.CLDR.Time.Reading, width: Int) -> String {
        let names = Self.entries(Self.row(periods, of: Self.periods))
        let rule = Self.entries(Self.row(periodRules, of: Self.periodRules))
        let hour = reading.hour % 24
        let half = hour < 12 ? "am" : "pm"
        var candidates: [String] = []
        if period != .half, reading.isOnTheHour, hour % 12 == 0 {
            let exact = hour == 0 ? "midnight" : "noon"
            if period == .halfWithNoon || rule[exact] != nil {
                candidates.append(exact)
            }
        }
        if period == .flexible {
            for start in stride(from: hour, through: 0, by: -1) {
                if let name = rule[String(start)] {
                    candidates.append(name)
                    break
                }
            }
        }
        let suffix = width == 4 ? "/wide" : width == 5 ? "/narrow" : ""
        for candidate in candidates {
            if let name = names[candidate + suffix] ?? names[candidate] {
                return name
            }
        }
        return names[half + suffix] ?? names[half, default: half]
    }
}
