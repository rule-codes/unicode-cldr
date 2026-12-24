extension Unicode.CLDR.Time {

    public enum Field: Unicode.CLDR.Field {
        case hour(Cycle)
        case minute
        case second
        case fraction
        case period(Period)
        case zone(Zone)
    }
}

extension Unicode.CLDR.Time.Field: CaseIterable {

    public static var allCases: [Self] {
        let cycles = Unicode.CLDR.Time.Cycle.allCases
        let periods = Unicode.CLDR.Time.Period.allCases
        let zones = Unicode.CLDR.Time.Zone.allCases
        var cases: [Self] = []
        cases.reserveCapacity(cycles.count + 3 + periods.count + zones.count)
        for cycle in cycles {
            cases.append(.hour(cycle))
        }
        cases.append(.minute)
        cases.append(.second)
        cases.append(.fraction)
        for period in periods {
            cases.append(.period(period))
        }
        for zone in zones {
            cases.append(.zone(zone))
        }
        return cases
    }
}

extension Unicode.CLDR.Time.Field {

    public init?(letter: Character) {
        switch letter {
        case "K": self = .hour(.h11)
        case "h": self = .hour(.h12)
        case "H": self = .hour(.h23)
        case "k": self = .hour(.h24)
        case "m": self = .minute
        case "s": self = .second
        case "S": self = .fraction
        case "a": self = .period(.half)
        case "b": self = .period(.halfWithNoon)
        case "B": self = .period(.flexible)
        case "z": self = .zone(.specific)
        case "v": self = .zone(.generic)
        case "O": self = .zone(.localized)
        case "Z": self = .zone(.basic)
        case "x": self = .zone(.iso)
        case "X": self = .zone(.isoWithZulu)
        default: return nil
        }
    }

    public var letter: Character {
        switch self {
        case .hour(.h11): "K"
        case .hour(.h12): "h"
        case .hour(.h23): "H"
        case .hour(.h24): "k"
        case .minute: "m"
        case .second: "s"
        case .fraction: "S"
        case .period(.half): "a"
        case .period(.halfWithNoon): "b"
        case .period(.flexible): "B"
        case .zone(.specific): "z"
        case .zone(.generic): "v"
        case .zone(.localized): "O"
        case .zone(.basic): "Z"
        case .zone(.iso): "x"
        case .zone(.isoWithZulu): "X"
        }
    }

    public func admits(width: Int) -> Bool {
        switch self {
        case .hour, .minute, .second: (1...2).contains(width)
        case .fraction: width >= 1
        case .zone(.specific): (1...4).contains(width)
        case .zone(.generic), .zone(.localized): width == 1 || width == 4
        case .period, .zone: (1...5).contains(width)
        }
    }
}
