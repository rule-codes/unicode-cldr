extension Unicode.CLDR.Resolution {

    var cycle: Unicode.CLDR.Time.Cycle {
        var rest = Substring(first)
        let language = String(rest.removeField(before: "-"))
        var script: Substring?
        var region: Substring?
        while let subtag = Self.subtag(&rest) {
            if script == nil, subtag.count == 4, subtag.allSatisfy({ $0.isLetter }) {
                script = subtag
            } else if region == nil, subtag.count == 2 || subtag.count == 3 {
                region = subtag
            }
        }
        if let region {
            return Unicode.CLDR.Time.Cycle.preferred(language + "-" + region)
                ?? Unicode.CLDR.Time.Cycle.preferred(String(region))
                ?? .h23
        }
        if let script, let cycle = Unicode.CLDR.Time.Cycle.preferred(language + "-" + script) {
            return cycle
        }
        return Unicode.CLDR.Time.Cycle.preferred(language) ?? .h23
    }
}
