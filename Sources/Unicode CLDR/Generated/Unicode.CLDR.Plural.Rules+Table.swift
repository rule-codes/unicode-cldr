import Cardinal

extension Unicode.CLDR.Plural.Rules {

    static func cardinal(_ key: String) -> Unicode.CLDR.Plural.Rules? {
        switch key {
        case "af": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ak": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "am":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "an": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ar":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n % 100 = 3..10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [3...10])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n % 100 = 11..99", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...99])]]),
            ])

        case "ars":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n % 100 = 3..10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [3...10])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n % 100 = 11..99", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...99])]]),
            ])

        case "as":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "asa": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ast":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "az": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "bal": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "be":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 2..4 and n % 100 != 12..14",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...4]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [12...14])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n % 10 = 0 or n % 10 = 5..9 or n % 100 = 11..14",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [5...9])],
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...14])],
                    ]
                ),
            ])

        case "bem": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "bez": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "bg": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "bho": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "blo":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
            ])

        case "bm": Unicode.CLDR.Plural.Rules([])

        case "bn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "bo": Unicode.CLDR.Plural.Rules([])

        case "br":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11,71,91",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11, 71...71, 91...91])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "n % 10 = 2 and n % 100 != 12,72,92",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...2]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [12...12, 72...72, 92...92])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 3..4,9 and n % 100 != 10..19,70..79,90..99",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [3...4, 9...9]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [10...19, 70...79, 90...99])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n != 0 and n % 1000000 = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.n, modulus: 1_000_000, .in, [0...0])]]
                ),
            ])

        case "brx": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "bs":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11 or f % 10 = 1 and f % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14 or f % 10 = 2..4 and f % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [2...4]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [12...14])],
                    ]
                ),
            ])

        case "ca":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "ce": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ceb":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i = 1,2,3 or v = 0 and i % 10 != 4,6,9 or v != 0 and f % 10 != 4,6,9",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1, 2...2, 3...3])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                    ]
                )
            ])

        case "cgg": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "chr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ckb": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "cs":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "i = 2..4 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [2...4]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(.many, source: "v != 0", condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])]]),
            ])

        case "csw": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "cv":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
            ])

        case "cy":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [3...3])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "da":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n = 1 or t != 0 and i = 0,1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])],
                        [Unicode.CLDR.Plural.Relation(.t, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0, 1...1])],
                    ]
                )
            ])

        case "de":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "doi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "dsb":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 100 = 1 or f % 100 = 1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [1...1])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [1...1])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "v = 0 and i % 100 = 2 or f % 100 = 2",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [2...2])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [2...2])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 100 = 3..4 or f % 100 = 3..4",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [3...4])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [3...4])],
                    ]
                ),
            ])

        case "dv": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "dz": Unicode.CLDR.Plural.Rules([])

        case "ee": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "el": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "en":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "eo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "es":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "et":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "eu": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "fa":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "ff": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "i = 0,1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0, 1...1])]])])

        case "fi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "fil":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i = 1,2,3 or v = 0 and i % 10 != 4,6,9 or v != 0 and f % 10 != 4,6,9",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1, 2...2, 3...3])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                    ]
                )
            ])

        case "fo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "fr":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "i = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "fur": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "fy":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "ga":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 3..6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [3...6])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 7..10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [7...10])]]),
            ])

        case "gd":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,11", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 11...11])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,12", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 12...12])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 3..10,13..19", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [3...10, 13...19])]]),
            ])

        case "gl":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "gsw": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "gu":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "guw": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "gv":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "v = 0 and i % 10 = 2",
                    condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...2])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 100 = 0,20,40,60,80",
                    condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [0...0, 20...20, 40...40, 60...60, 80...80])]]
                ), Unicode.CLDR.Plural.Rule(.many, source: "v != 0", condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])]]),
            ])

        case "ha": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "haw": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "he":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0 or i = 0 and v != 0",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])],
                        [Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "i = 2 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [2...2]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
            ])

        case "hi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "hnj": Unicode.CLDR.Plural.Rules([])

        case "hr":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11 or f % 10 = 1 and f % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14 or f % 10 = 2..4 and f % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [2...4]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [12...14])],
                    ]
                ),
            ])

        case "hsb":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 100 = 1 or f % 100 = 1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [1...1])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [1...1])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "v = 0 and i % 100 = 2 or f % 100 = 2",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [2...2])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [2...2])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 100 = 3..4 or f % 100 = 3..4",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [3...4])],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [3...4])],
                    ]
                ),
            ])

        case "hu": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "hy": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "i = 0,1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0, 1...1])]])])

        case "ia":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "id": Unicode.CLDR.Plural.Rules([])

        case "ie":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "ig": Unicode.CLDR.Plural.Rules([])

        case "ii": Unicode.CLDR.Plural.Rules([])

        case "io":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "is":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "t = 0 and i % 10 = 1 and i % 100 != 11 or t % 10 = 1 and t % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.t, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.t, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.t, modulus: 100, .notIn, [11...11])],
                    ]
                )
            ])

        case "it":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "iu":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "ja": Unicode.CLDR.Plural.Rules([])

        case "jbo": Unicode.CLDR.Plural.Rules([])

        case "jgo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "jmc": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "jv": Unicode.CLDR.Plural.Rules([])

        case "jw": Unicode.CLDR.Plural.Rules([])

        case "ka": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kab": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "i = 0,1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0, 1...1])]])])

        case "kaj": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kcg": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kde": Unicode.CLDR.Plural.Rules([])

        case "kea": Unicode.CLDR.Plural.Rules([])

        case "kk": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kkj": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kl": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "km": Unicode.CLDR.Plural.Rules([])

        case "kn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "ko": Unicode.CLDR.Plural.Rules([])

        case "kok":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "kok-Latn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "ks": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ksb": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ksh":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
            ])

        case "ku": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "kw":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "n % 100 = 2,22,42,62,82 or n % 1000 = 0 and n % 100000 = 1000..20000,40000,60000,80000 or n != 0 and n % 1000000 = 100000",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [2...2, 22...22, 42...42, 62...62, 82...82])],
                        [
                            Unicode.CLDR.Plural.Relation(.n, modulus: 1000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.n, modulus: 100_000, .in, [1000...20_000, 40_000...40_000, 60_000...60_000, 80_000...80_000]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.n, modulus: 1_000_000, .in, [100_000...100_000])],
                    ]
                ), Unicode.CLDR.Plural.Rule(.few, source: "n % 100 = 3,23,43,63,83", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [3...3, 23...23, 43...43, 63...63, 83...83])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n != 1 and n % 100 = 1,21,41,61,81",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [1...1, 21...21, 41...41, 61...61, 81...81])]]
                ),
            ])

        case "ky": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "lag":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0,1 and n != 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0, 1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [0...0])]]
                ),
            ])

        case "lb": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "lg": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "lij":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "lkt": Unicode.CLDR.Plural.Rules([])

        case "lld":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "ln": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "lo": Unicode.CLDR.Plural.Rules([])

        case "lt":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11..19",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...19])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 2..9 and n % 100 != 11..19",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...9]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...19])]]
                ), Unicode.CLDR.Plural.Rule(.many, source: "f != 0", condition: [[Unicode.CLDR.Plural.Relation(.f, modulus: nil, .notIn, [0...0])]]),
            ])

        case "lv":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .zero,
                    source: "n % 10 = 0 or n % 100 = 11..19 or v = 2 and f % 100 = 11..19",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...19])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [11...19])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11 or v = 2 and f % 10 = 1 and f % 100 != 11 or v != 2 and f % 10 = 1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])],
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1])],
                    ]
                ),
            ])

        case "mas": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "mg": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "mgo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "mk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11 or f % 10 = 1 and f % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11])],
                    ]
                )
            ])

        case "ml": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "mn": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "mo":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v != 0 or n = 0 or n != 1 and n % 100 = 1..19",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])],
                        [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [1...19])],
                    ]
                ),
            ])

        case "mr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ms": Unicode.CLDR.Plural.Rules([])

        case "mt":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n = 0 or n % 100 = 3..10",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [3...10])]]
                ), Unicode.CLDR.Plural.Rule(.many, source: "n % 100 = 11..19", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...19])]]),
            ])

        case "my": Unicode.CLDR.Plural.Rules([])

        case "nah": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "naq":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "nb": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nd": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ne": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nl":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "nn": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nnh": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "no": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nqo": Unicode.CLDR.Plural.Rules([])

        case "nr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nso": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "ny": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "nyn": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "om": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "or": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "os": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "osa": Unicode.CLDR.Plural.Rules([])

        case "pa": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "pap": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "pcm":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "pl":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ]
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "v = 0 and i != 1 and i % 10 = 0..1 or v = 0 and i % 10 = 5..9 or v = 0 and i % 100 = 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [0...1]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [5...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [12...14])],
                    ]
                ),
            ])

        case "prg":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .zero,
                    source: "n % 10 = 0 or n % 100 = 11..19 or v = 2 and f % 100 = 11..19",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [11...19])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .in, [11...19])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11 or v = 2 and f % 10 = 1 and f % 100 != 11 or v != 2 and f % 10 = 1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])],
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [2...2]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1])],
                    ]
                ),
            ])

        case "ps": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "pt":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "i = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "pt-PT":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "rm": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ro":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v != 0 or n = 0 or n != 1 and n % 100 = 1..19",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0])],
                        [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [1...19])],
                    ]
                ),
            ])

        case "rof": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ru":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ]
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ]
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "v = 0 and i % 10 = 0 or v = 0 and i % 10 = 5..9 or v = 0 and i % 100 = 11..14",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [0...0])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [5...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [11...14])],
                    ]
                ),
            ])

        case "rwk": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "sah": Unicode.CLDR.Plural.Rules([])

        case "saq": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "sat":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "sc":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "scn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "sd": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "sdh": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "se":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "seh": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ses": Unicode.CLDR.Plural.Rules([])

        case "sg": Unicode.CLDR.Plural.Rules([])

        case "sgs":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])]]
                ), Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n != 2 and n % 10 = 2..9 and n % 100 != 11..19",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [2...2]), Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...9]),
                            Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...19]),
                        ]
                    ]
                ), Unicode.CLDR.Plural.Rule(.many, source: "f != 0", condition: [[Unicode.CLDR.Plural.Relation(.f, modulus: nil, .notIn, [0...0])]]),
            ])

        case "sh":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11 or f % 10 = 1 and f % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14 or f % 10 = 2..4 and f % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [2...4]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [12...14])],
                    ]
                ),
            ])

        case "shi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                ),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 2..10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...10])]]),
            ])

        case "si":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n = 0,1 or i = 0 and f = 1",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0, 1...1])],
                        [Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.f, modulus: nil, .in, [1...1])],
                    ]
                )
            ])

        case "sk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "i = 2..4 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [2...4]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(.many, source: "v != 0", condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])]]),
            ])

        case "sl":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 100 = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [1...1])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "v = 0 and i % 100 = 2",
                    condition: [[Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [2...2])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 100 = 3..4 or v != 0",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [3...4])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0])],
                    ]
                ),
            ])

        case "sma":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "smi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "smj":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "smn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "sms":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
            ])

        case "sn": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "so": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "sq": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "sr":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11 or f % 10 = 1 and f % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [11...11])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14 or f % 10 = 2..4 and f % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ],
                        [Unicode.CLDR.Plural.Relation(.f, modulus: 10, .in, [2...4]), Unicode.CLDR.Plural.Relation(.f, modulus: 100, .notIn, [12...14])],
                    ]
                ),
            ])

        case "ss": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ssy": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "st": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "su": Unicode.CLDR.Plural.Rules([])

        case "sv":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "sw":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "syr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ta": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "te": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "teo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "tg":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "th": Unicode.CLDR.Plural.Rules([])

        case "ti": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "tig": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "tk": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "tl":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i = 1,2,3 or v = 0 and i % 10 != 4,6,9 or v != 0 and f % 10 != 4,6,9",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1, 2...2, 3...3])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .notIn, [0...0]), Unicode.CLDR.Plural.Relation(.f, modulus: 10, .notIn, [4...4, 6...6, 9...9])],
                    ]
                )
            ])

        case "tn": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "to": Unicode.CLDR.Plural.Rules([])

        case "tpi": Unicode.CLDR.Plural.Rules([])

        case "tr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ts": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "tzm":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n = 0..1 or n = 11..99",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...99])]]
                )
            ])

        case "ug": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "uk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "v = 0 and i % 10 = 1 and i % 100 != 11",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11]),
                        ]
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "v = 0 and i % 10 = 2..4 and i % 100 != 12..14",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...4]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...14]),
                        ]
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "v = 0 and i % 10 = 0 or v = 0 and i % 10 = 5..9 or v = 0 and i % 100 = 11..14",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [0...0])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [5...9])],
                        [Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [11...14])],
                    ]
                ),
            ])

        case "und": Unicode.CLDR.Plural.Rules([])

        case "ur":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "uz": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ve": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "vec":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "e = 0 and i != 0 and i % 1000000 = 0 and v = 0 or e != 0..5",
                    condition: [
                        [
                            Unicode.CLDR.Plural.Relation(.e, modulus: nil, .in, [0...0]), Unicode.CLDR.Plural.Relation(.i, modulus: nil, .notIn, [0...0]),
                            Unicode.CLDR.Plural.Relation(.i, modulus: 1_000_000, .in, [0...0]),
                            Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0]),
                        ], [Unicode.CLDR.Plural.Relation(.e, modulus: nil, .notIn, [0...5])],
                    ]
                ),
            ])

        case "vi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        case "vo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "vun": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "wa": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 0..1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...1])]])])

        case "wae": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "wo": Unicode.CLDR.Plural.Rules([])

        case "xh": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "xog": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "yi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 1 and v = 0",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1]), Unicode.CLDR.Plural.Relation(.v, modulus: nil, .in, [0...0])]]
                )
            ])

        case "yo": Unicode.CLDR.Plural.Rules([])

        case "yue": Unicode.CLDR.Plural.Rules([])

        case "zh": Unicode.CLDR.Plural.Rules([])

        case "zu":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i = 0 or n = 1",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]
                )
            ])

        default: nil
        }
    }

    static func ordinal(_ key: String) -> Unicode.CLDR.Plural.Rules? {
        switch key {
        case "af": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.few, source: "i % 100 = 2..19", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [2...19])]])])

        case "am": Unicode.CLDR.Plural.Rules([])

        case "an": Unicode.CLDR.Plural.Rules([])

        case "ar": Unicode.CLDR.Plural.Rules([])

        case "as":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,5,7,8,9,10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 5...5, 7...7, 8...8, 9...9, 10...10])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "ast": Unicode.CLDR.Plural.Rules([])

        case "az":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i % 10 = 1,2,5,7,8 or i % 100 = 20,50,70,80",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1, 2...2, 5...5, 7...7, 8...8])],
                        [Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [20...20, 50...50, 70...70, 80...80])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "i % 10 = 3,4 or i % 1000 = 100,200,300,400,500,600,700,800,900",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [3...3, 4...4])],
                        [Unicode.CLDR.Plural.Relation(.i, modulus: 1000, .in, [100...100, 200...200, 300...300, 400...400, 500...500, 600...600, 700...700, 800...800, 900...900])],
                    ]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "i = 0 or i % 10 = 6 or i % 100 = 40,60,90",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [6...6])],
                        [Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [40...40, 60...60, 90...90])],
                    ]
                ),
            ])

        case "bal": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "be":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 2,3 and n % 100 != 12,13",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...2, 3...3]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [12...12, 13...13])]]
                )
            ])

        case "bg":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i % 10 = 1 and i % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "i % 10 = 2 and i % 100 != 12",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...2]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...12])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "i % 10 = 3,4 and i % 100 != 13,14",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [3...3, 4...4]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [13...13, 14...14])]]
                ),
            ])

        case "blo":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "i = 0", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "i = 1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "i = 2,3,4,5,6", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [2...2, 3...3, 4...4, 5...5, 6...6])]]),
            ])

        case "bn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,5,7,8,9,10", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 5...5, 7...7, 8...8, 9...9, 10...10])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "bs": Unicode.CLDR.Plural.Rules([])

        case "ca":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
            ])

        case "ce": Unicode.CLDR.Plural.Rules([])

        case "cs": Unicode.CLDR.Plural.Rules([])

        case "cv": Unicode.CLDR.Plural.Rules([])

        case "cy":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.zero, source: "n = 0,7,8,9", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [0...0, 7...7, 8...8, 9...9])]]),
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 3,4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [3...3, 4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 5,6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [5...5, 6...6])]]),
            ])

        case "da": Unicode.CLDR.Plural.Rules([])

        case "de": Unicode.CLDR.Plural.Rules([])

        case "dsb": Unicode.CLDR.Plural.Rules([])

        case "el": Unicode.CLDR.Plural.Rules([])

        case "en":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1 and n % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "n % 10 = 2 and n % 100 != 12",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [2...2]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [12...12])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 3 and n % 100 != 13",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [3...3]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [13...13])]]
                ),
            ])

        case "es":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1,3 and n % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1, 3...3]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11])]]
                )
            ])

        case "et": Unicode.CLDR.Plural.Rules([])

        case "eu": Unicode.CLDR.Plural.Rules([])

        case "fa": Unicode.CLDR.Plural.Rules([])

        case "fi": Unicode.CLDR.Plural.Rules([])

        case "fil": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "fr": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "fy": Unicode.CLDR.Plural.Rules([])

        case "ga": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "gd":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,11", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 11...11])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,12", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 12...12])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 3,13", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [3...3, 13...13])]]),
            ])

        case "gl": Unicode.CLDR.Plural.Rules([])

        case "gsw": Unicode.CLDR.Plural.Rules([])

        case "gu":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "he": Unicode.CLDR.Plural.Rules([])

        case "hi":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "hr": Unicode.CLDR.Plural.Rules([])

        case "hsb": Unicode.CLDR.Plural.Rules([])

        case "hu": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1,5", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 5...5])]])])

        case "hy": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ia": Unicode.CLDR.Plural.Rules([])

        case "id": Unicode.CLDR.Plural.Rules([])

        case "ie": Unicode.CLDR.Plural.Rules([])

        case "is": Unicode.CLDR.Plural.Rules([])

        case "it":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80,800", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...80, 800...800])]])
            ])

        case "ja": Unicode.CLDR.Plural.Rules([])

        case "ka":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "i = 1", condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "i = 0 or i % 100 = 2..20,40,60,80",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: nil, .in, [0...0])], [Unicode.CLDR.Plural.Relation(.i, modulus: 100, .in, [2...20, 40...40, 60...60, 80...80])]]
                ),
            ])

        case "kk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n % 10 = 6 or n % 10 = 9 or n % 10 = 0 and n != 0",
                    condition: [
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [6...6])], [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [9...9])],
                        [Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [0...0]), Unicode.CLDR.Plural.Relation(.n, modulus: nil, .notIn, [0...0])],
                    ]
                )
            ])

        case "km": Unicode.CLDR.Plural.Rules([])

        case "kn": Unicode.CLDR.Plural.Rules([])

        case "ko": Unicode.CLDR.Plural.Rules([])

        case "kok":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
            ])

        case "kok-Latn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
            ])

        case "kw":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n = 1..4 or n % 100 = 1..4,21..24,41..44,61..64,81..84",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...4])], [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [1...4, 21...24, 41...44, 61...64, 81...84])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n = 5 or n % 100 = 5",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [5...5])], [Unicode.CLDR.Plural.Relation(.n, modulus: 100, .in, [5...5])]]
                ),
            ])

        case "ky": Unicode.CLDR.Plural.Rules([])

        case "lij":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80..89,800..899", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...89, 800...899])]])
            ])

        case "lld":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80,800", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...80, 800...800])]])
            ])

        case "lo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "lt": Unicode.CLDR.Plural.Rules([])

        case "lv": Unicode.CLDR.Plural.Rules([])

        case "mk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "i % 10 = 1 and i % 100 != 11",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [1...1]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [11...11])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .two,
                    source: "i % 10 = 2 and i % 100 != 12",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [2...2]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [12...12])]]
                ),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "i % 10 = 7,8 and i % 100 != 17,18",
                    condition: [[Unicode.CLDR.Plural.Relation(.i, modulus: 10, .in, [7...7, 8...8]), Unicode.CLDR.Plural.Relation(.i, modulus: 100, .notIn, [17...17, 18...18])]]
                ),
            ])

        case "ml": Unicode.CLDR.Plural.Rules([])

        case "mn": Unicode.CLDR.Plural.Rules([])

        case "mo": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "mr":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
            ])

        case "ms": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "my": Unicode.CLDR.Plural.Rules([])

        case "nb": Unicode.CLDR.Plural.Rules([])

        case "ne": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1..4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...4])]])])

        case "nl": Unicode.CLDR.Plural.Rules([])

        case "no": Unicode.CLDR.Plural.Rules([])

        case "or":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1,5,7..9", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1, 5...5, 7...9])]]),
                Unicode.CLDR.Plural.Rule(.two, source: "n = 2,3", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [2...2, 3...3])]]),
                Unicode.CLDR.Plural.Rule(.few, source: "n = 4", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [4...4])]]),
                Unicode.CLDR.Plural.Rule(.many, source: "n = 6", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [6...6])]]),
            ])

        case "pa": Unicode.CLDR.Plural.Rules([])

        case "pl": Unicode.CLDR.Plural.Rules([])

        case "prg": Unicode.CLDR.Plural.Rules([])

        case "ps": Unicode.CLDR.Plural.Rules([])

        case "pt": Unicode.CLDR.Plural.Rules([])

        case "ro": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "ru": Unicode.CLDR.Plural.Rules([])

        case "sc":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80,800", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...80, 800...800])]])
            ])

        case "scn":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80..89,800..899", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...89, 800...899])]])
            ])

        case "sd": Unicode.CLDR.Plural.Rules([])

        case "sh": Unicode.CLDR.Plural.Rules([])

        case "si": Unicode.CLDR.Plural.Rules([])

        case "sk": Unicode.CLDR.Plural.Rules([])

        case "sl": Unicode.CLDR.Plural.Rules([])

        case "sq":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]]),
                Unicode.CLDR.Plural.Rule(
                    .many,
                    source: "n % 10 = 4 and n % 100 != 14",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [4...4]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [14...14])]]
                ),
            ])

        case "sr": Unicode.CLDR.Plural.Rules([])

        case "sv":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .one,
                    source: "n % 10 = 1,2 and n % 100 != 11,12",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [1...1, 2...2]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [11...11, 12...12])]]
                )
            ])

        case "sw": Unicode.CLDR.Plural.Rules([])

        case "ta": Unicode.CLDR.Plural.Rules([])

        case "te": Unicode.CLDR.Plural.Rules([])

        case "tg": Unicode.CLDR.Plural.Rules([])

        case "th": Unicode.CLDR.Plural.Rules([])

        case "tk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 6,9 or n = 10",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [6...6, 9...9])], [Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [10...10])]]
                )
            ])

        case "tl": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "tpi": Unicode.CLDR.Plural.Rules([])

        case "tr": Unicode.CLDR.Plural.Rules([])

        case "uk":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(
                    .few,
                    source: "n % 10 = 3 and n % 100 != 13",
                    condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: 10, .in, [3...3]), Unicode.CLDR.Plural.Relation(.n, modulus: 100, .notIn, [13...13])]]
                )
            ])

        case "und": Unicode.CLDR.Plural.Rules([])

        case "ur": Unicode.CLDR.Plural.Rules([])

        case "uz": Unicode.CLDR.Plural.Rules([])

        case "vec":
            Unicode.CLDR.Plural.Rules([
                Unicode.CLDR.Plural.Rule(.many, source: "n = 11,8,80,800", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [11...11, 8...8, 80...80, 800...800])]])
            ])

        case "vi": Unicode.CLDR.Plural.Rules([Unicode.CLDR.Plural.Rule(.one, source: "n = 1", condition: [[Unicode.CLDR.Plural.Relation(.n, modulus: nil, .in, [1...1])]])])

        case "yue": Unicode.CLDR.Plural.Rules([])

        case "zh": Unicode.CLDR.Plural.Rules([])

        case "zu": Unicode.CLDR.Plural.Rules([])

        default: nil
        }
    }
}
