extension Unicode.CLDR.Record {

    var zone: Unicode.CLDR.Time.Zone.Data {
        Unicode.CLDR.Time.Zone.Data(Self.zones[zones])
    }

    func joint(_ joint: Unicode.CLDR.DateTime.Joint, _ style: Unicode.CLDR.Date.Style) -> Substring {
        Self.joints[joints].split(separator: "\n")[(joint == .atTime ? 0 : 4) + style.row]
    }

    func period(_ period: Unicode.CLDR.Time.Period, at reading: Unicode.CLDR.Time.Reading, width: Int) -> String {
        let names = Self.entries(Self.periods[periods])
        let rule = Self.entries(Self.periodRules[periodRules])
        let hour = reading.hour % 24
        let half = hour < 12 ? "am" : "pm"
        var candidates: [String] = []
        if period != .half, reading.isOnTheHour, hour % 12 == 0 {
            let exact = hour == 0 ? "midnight" : "noon"
            if period == .halfWithNoon || rule[exact] != nil {
                candidates.append(exact)
            }
        }
        if period == .flexible, let name = (0...hour).reversed().lazy.compactMap({ rule[String($0)] }).first {
            candidates.append(name)
        }
        let suffix = width == 4 ? "/wide" : width == 5 ? "/narrow" : ""
        for candidate in candidates {
            if let name = names[candidate + suffix] ?? names[candidate] {
                return name
            }
        }
        return names[half + suffix] ?? names[half] ?? half
    }
}
