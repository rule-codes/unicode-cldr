# unicode-cldr

An independent implementation of Unicode CLDR, not in any way associated with or endorsed or sponsored by Unicode, Inc. (aka The Unicode Consortium).

Use this package when you show a date, a number or a count to a person in their own language: date.formatted(.long, in: .nl) is "10 november 2026", Unicode.CLDR.months(.wide, in: .nl)[.march] is "maart", Unicode.CLDR.plural(3, in: .nl) is .other and 1234.5.formatted(.decimal, in: .nl) is "1.234,5".

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/unicode-cldr", branch: "main")`
- `.product(name: "Unicode CLDR", package: "unicode-cldr")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Unicode CLDR` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Unicode_CLDR

- `Unicode.CLDR` (enum)
- `Unicode.CLDR.Context` (enum)
- `Unicode.CLDR.Currency` (enum)
- `Unicode.CLDR.Date` (enum)
- `Unicode.CLDR.Date.Field` (enum)
- `Unicode.CLDR.Date.Pattern` (typealias)
- `Unicode.CLDR.Date.Skeleton` (typealias)
- `Unicode.CLDR.Date.Style` (enum)
- `Unicode.CLDR.DateTime` (enum)
- `Unicode.CLDR.DateTime.Field` (enum)
- `Unicode.CLDR.DateTime.Joint` (enum)
- `Unicode.CLDR.DateTime.Pattern` (typealias)
- `Unicode.CLDR.DateTime.Skeleton` (typealias)
- `Unicode.CLDR.Days` (struct)
- `Unicode.CLDR.Days.Width` (enum)
- `Unicode.CLDR.Direction` (enum)
- `Unicode.CLDR.Field` (protocol)
- `Unicode.CLDR.List` (enum)
- `Unicode.CLDR.List.Kind` (enum)
- `Unicode.CLDR.List.Pattern` (struct)
- `Unicode.CLDR.List.Width` (enum)
- `Unicode.CLDR.Month` (enum)
- `Unicode.CLDR.Months` (struct)
- `Unicode.CLDR.Months.Width` (enum)
- `Unicode.CLDR.Number` (enum)
- `Unicode.CLDR.Number.Decimal` (struct)
- `Unicode.CLDR.Number.Decimal.Error` (enum)
- `Unicode.CLDR.Number.Format` (struct)
- `Unicode.CLDR.Number.Format.Grouping` (enum)
- `Unicode.CLDR.Number.Format.Priority` (enum)
- `Unicode.CLDR.Number.Format.Rounding` (enum)
- `Unicode.CLDR.Number.Format.Sign` (enum)
- `Unicode.CLDR.Number.Format.TrailingZeros` (enum)
- `Unicode.CLDR.Number.Part` (enum)
- `Unicode.CLDR.Number.Pattern` (struct)
- `Unicode.CLDR.Number.Pattern.Affix` (enum)
- `Unicode.CLDR.Number.Pattern.Affixes` (struct)
- `Unicode.CLDR.Number.Pattern.Error` (enum)
- `Unicode.CLDR.Number.Pattern.Grouping` (struct)
- `Unicode.CLDR.Number.Symbols` (struct)
- `Unicode.CLDR.Pattern` (struct)
- `Unicode.CLDR.Pattern.Element` (enum)
- `Unicode.CLDR.Pattern.Error` (enum)
- `Unicode.CLDR.Plural` (enum)
- `Unicode.CLDR.Plural.Category` (enum)
- `Unicode.CLDR.Plural.FewOther` (enum)
- `Unicode.CLDR.Plural.Kind` (enum)
- `Unicode.CLDR.Plural.Language` (struct)
- `Unicode.CLDR.Plural.ManyOther` (enum)
- `Unicode.CLDR.Plural.OneFewManyOther` (enum)
- `Unicode.CLDR.Plural.OneFewOther` (enum)
- `Unicode.CLDR.Plural.OneManyOther` (enum)
- `Unicode.CLDR.Plural.OneOther` (enum)
- `Unicode.CLDR.Plural.OneTwoFewManyOther` (enum)
- `Unicode.CLDR.Plural.OneTwoFewOther` (enum)
- `Unicode.CLDR.Plural.OneTwoManyOther` (enum)
- `Unicode.CLDR.Plural.OneTwoOther` (enum)
- `Unicode.CLDR.Plural.Operand` (enum)
- `Unicode.CLDR.Plural.Operands` (struct)
- `Unicode.CLDR.Plural.Other` (enum)
- `Unicode.CLDR.Plural.Protocol` (typealias)
- `Unicode.CLDR.Plural.Relation` (struct)
- `Unicode.CLDR.Plural.Relation.Comparison` (enum)
- `Unicode.CLDR.Plural.Rule` (struct)
- `Unicode.CLDR.Plural.Rule.Error` (enum)
- `Unicode.CLDR.Plural.Rules` (struct)
- `Unicode.CLDR.Plural.ZeroOneFewOther` (enum)
- `Unicode.CLDR.Plural.ZeroOneOther` (enum)
- `Unicode.CLDR.Plural.ZeroOneTwoFewManyOther` (enum)
- `Unicode.CLDR.Release` (struct)
- `Unicode.CLDR.Skeleton` (struct)
- `Unicode.CLDR.Time` (enum)
- `Unicode.CLDR.Time.Clock` (enum)
- `Unicode.CLDR.Time.Cycle` (enum)
- `Unicode.CLDR.Time.Field` (enum)
- `Unicode.CLDR.Time.Pattern` (typealias)
- `Unicode.CLDR.Time.Period` (enum)
- `Unicode.CLDR.Time.Skeleton` (typealias)
- `Unicode.CLDR.Time.Style` (typealias)
- `Unicode.CLDR.Time.Zone` (enum)
- `Unicode.CLDR.Unit` (enum)
- `Unicode.CLDR.Unit.Duration` (enum)
- `Unicode.CLDR.Unit.Pattern` (struct)
- `Unicode.CLDR.Unit.Width` (enum)
