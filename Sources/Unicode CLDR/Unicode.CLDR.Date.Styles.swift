extension Unicode.CLDR.Date {

    struct Styles<Value: Sendable>: Sendable {

        let full: Value

        let long: Value

        let medium: Value

        let short: Value
    }
}

extension Unicode.CLDR.Date.Styles {

    subscript(style: Unicode.CLDR.Date.Style) -> Value {
        switch style {
        case .full: full
        case .long: long
        case .medium: medium
        case .short: short
        }
    }
}
