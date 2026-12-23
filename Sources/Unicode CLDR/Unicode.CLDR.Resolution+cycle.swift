extension Unicode.CLDR.Resolution {

    var cycle: Unicode.CLDR.Time.Cycle {
        let subtags = first.split(separator: "-")
        let language = String(subtags[0])
        let script = subtags.dropFirst().first { $0.count == 4 && $0.allSatisfy(\.isLetter) }
        let region = subtags.dropFirst().first { $0.count == 2 || $0.count == 3 }
        let keys =
            if let region {
                [language + "-" + region, String(region)]
            } else if let script {
                [language + "-" + script, language]
            } else {
                [language]
            }
        return keys.lazy.compactMap(Unicode.CLDR.Time.Cycle.preferred).first ?? .h23
    }
}
