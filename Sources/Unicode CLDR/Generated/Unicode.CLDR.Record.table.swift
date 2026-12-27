extension Unicode.CLDR.Record {

    static let root = Unicode.CLDR.Record(
        months: [0, 1, 0, 0, 1, 0],
        days: [0, 1, 0, 0, 0, 1, 0, 0],
        eras: [0, 0, 0],
        dates: 90,
        numbers: 1,
        skeletons: 124,
        intervals: 118,
        currency: 37,
        direction: .leftToRight,
        times: 0,
        joints: 0,
        clocks: 0,
        periods: 0,
        periodRules: 0,
        zones: 0
    )

    static func entry(_ key: String) -> Unicode.CLDR.Record? {
        switch key {
        case "af":
            Unicode.CLDR.Record(
                months: [2, 3, 4, 2, 3, 4],
                days: [2, 3, 2, 4, 2, 3, 2, 4],
                eras: [1, 2, 1],
                dates: 0,
                numbers: 0,
                skeletons: 0,
                intervals: 0,
                currency: 0,
                direction: .leftToRight,
                times: 0,
                joints: 1,
                clocks: 1,
                periods: 1,
                periodRules: 1,
                zones: 0
            )

        case "af-NA":
            Unicode.CLDR.Record(
                months: [2, 3, 4, 2, 3, 4],
                days: [2, 3, 2, 4, 2, 3, 2, 4],
                eras: [1, 2, 1],
                dates: 0,
                numbers: 0,
                skeletons: 0,
                intervals: 0,
                currency: 1,
                direction: .leftToRight,
                times: 1,
                joints: 1,
                clocks: 1,
                periods: 1,
                periodRules: 1,
                zones: 0
            )

        case "ak":
            Unicode.CLDR.Record(
                months: [5, 6, 5, 5, 7, 5],
                days: [5, 6, 5, 7, 5, 6, 5, 7],
                eras: [3, 4, 3],
                dates: 1,
                numbers: 1,
                skeletons: 1,
                intervals: 1,
                currency: 2,
                direction: .leftToRight,
                times: 1,
                joints: 2,
                clocks: 2,
                periods: 2,
                periodRules: 0,
                zones: 0
            )

        case "am":
            Unicode.CLDR.Record(
                months: [8, 9, 10, 8, 9, 10],
                days: [8, 9, 9, 10, 8, 9, 9, 10],
                eras: [5, 6, 5],
                dates: 2,
                numbers: 2,
                skeletons: 2,
                intervals: 2,
                currency: 3,
                direction: .leftToRight,
                times: 2,
                joints: 0,
                clocks: 3,
                periods: 3,
                periodRules: 2,
                zones: 1
            )

        case "ar", "ar-AE", "ar-EH":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 3,
                skeletons: 3,
                intervals: 3,
                currency: 4,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-BH", "ar-EG", "ar-KW", "ar-OM", "ar-QA", "ar-SD", "ar-TD", "ar-YE":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-DJ":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 6,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-DZ", "ar-TN":
            Unicode.CLDR.Record(
                months: [13, 14, 13, 13, 14, 13],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 5,
                skeletons: 3,
                intervals: 3,
                currency: 4,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-ER":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 7,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-IL":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 3,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-IQ":
            Unicode.CLDR.Record(
                months: [15, 16, 17, 17, 16, 17],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-JO", "ar-PS", "ar-SY":
            Unicode.CLDR.Record(
                months: [17, 16, 17, 17, 16, 17],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-KM":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 8,
                direction: .rightToLeft,
                times: 0,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-LB":
            Unicode.CLDR.Record(
                months: [17, 16, 17, 17, 16, 17],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 9,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-LY":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 5,
                skeletons: 3,
                intervals: 3,
                currency: 4,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 5,
                periodRules: 3,
                zones: 2
            )

        case "ar-MA":
            Unicode.CLDR.Record(
                months: [18, 19, 18, 18, 19, 18],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 5,
                skeletons: 3,
                intervals: 3,
                currency: 4,
                direction: .rightToLeft,
                times: 0,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-MR":
            Unicode.CLDR.Record(
                months: [20, 21, 20, 20, 21, 20],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-SA":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 5,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 5,
                periodRules: 3,
                zones: 2
            )

        case "ar-SO":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 10,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "ar-SS":
            Unicode.CLDR.Record(
                months: [11, 12, 11, 11, 12, 11],
                days: [11, 12, 13, 11, 11, 12, 13, 11],
                eras: [7, 8, 7],
                dates: 3,
                numbers: 4,
                skeletons: 3,
                intervals: 3,
                currency: 11,
                direction: .rightToLeft,
                times: 2,
                joints: 3,
                clocks: 0,
                periods: 4,
                periodRules: 3,
                zones: 2
            )

        case "as":
            Unicode.CLDR.Record(
                months: [22, 23, 24, 22, 23, 24],
                days: [14, 15, 14, 16, 14, 15, 14, 16],
                eras: [9, 10, 9],
                dates: 4,
                numbers: 6,
                skeletons: 4,
                intervals: 4,
                currency: 12,
                direction: .leftToRight,
                times: 4,
                joints: 4,
                clocks: 4,
                periods: 6,
                periodRules: 0,
                zones: 0
            )

        case "az", "az-Latn":
            Unicode.CLDR.Record(
                months: [25, 26, 27, 25, 28, 27],
                days: [17, 18, 19, 20, 19, 18, 19, 20],
                eras: [11, 12, 11],
                dates: 5,
                numbers: 7,
                skeletons: 5,
                intervals: 5,
                currency: 13,
                direction: .leftToRight,
                times: 0,
                joints: 5,
                clocks: 5,
                periods: 7,
                periodRules: 4,
                zones: 0
            )

        case "be", "be-tarask":
            Unicode.CLDR.Record(
                months: [29, 30, 31, 32, 30, 33],
                days: [21, 22, 21, 23, 21, 22, 21, 23],
                eras: [13, 14, 13],
                dates: 6,
                numbers: 8,
                skeletons: 6,
                intervals: 6,
                currency: 14,
                direction: .leftToRight,
                times: 5,
                joints: 6,
                clocks: 6,
                periods: 8,
                periodRules: 0,
                zones: 0
            )

        case "bg":
            Unicode.CLDR.Record(
                months: [34, 35, 36, 34, 35, 36],
                days: [24, 25, 24, 26, 24, 25, 24, 26],
                eras: [15, 16, 15],
                dates: 7,
                numbers: 8,
                skeletons: 7,
                intervals: 7,
                currency: 15,
                direction: .leftToRight,
                times: 6,
                joints: 7,
                clocks: 7,
                periods: 9,
                periodRules: 5,
                zones: 3
            )

        case "bn":
            Unicode.CLDR.Record(
                months: [37, 38, 39, 40, 38, 39],
                days: [27, 28, 29, 30, 27, 28, 29, 30],
                eras: [17, 18, 17],
                dates: 8,
                numbers: 6,
                skeletons: 8,
                intervals: 8,
                currency: 16,
                direction: .leftToRight,
                times: 2,
                joints: 8,
                clocks: 8,
                periods: 10,
                periodRules: 6,
                zones: 4
            )

        case "bn-IN":
            Unicode.CLDR.Record(
                months: [41, 42, 39, 43, 42, 39],
                days: [27, 28, 31, 30, 27, 28, 31, 30],
                eras: [19, 20, 19],
                dates: 8,
                numbers: 9,
                skeletons: 8,
                intervals: 8,
                currency: 17,
                direction: .leftToRight,
                times: 2,
                joints: 8,
                clocks: 8,
                periods: 11,
                periodRules: 6,
                zones: 4
            )

        case "bs", "bs-Latn":
            Unicode.CLDR.Record(
                months: [44, 44, 45, 44, 46, 45],
                days: [32, 33, 32, 34, 32, 35, 32, 34],
                eras: [21, 22, 23],
                dates: 9,
                numbers: 7,
                skeletons: 9,
                intervals: 9,
                currency: 18,
                direction: .leftToRight,
                times: 0,
                joints: 9,
                clocks: 9,
                periods: 12,
                periodRules: 7,
                zones: 5
            )

        case "ca", "ca-AD", "ca-ES-valencia", "ca-IT":
            Unicode.CLDR.Record(
                months: [47, 48, 49, 50, 48, 51],
                days: [36, 36, 36, 37, 36, 36, 36, 37],
                eras: [24, 25, 24],
                dates: 10,
                numbers: 7,
                skeletons: 10,
                intervals: 10,
                currency: 19,
                direction: .leftToRight,
                times: 7,
                joints: 10,
                clocks: 10,
                periods: 13,
                periodRules: 8,
                zones: 0
            )

        case "ca-FR":
            Unicode.CLDR.Record(
                months: [47, 48, 49, 50, 48, 51],
                days: [36, 36, 36, 37, 36, 36, 36, 37],
                eras: [24, 25, 24],
                dates: 10,
                numbers: 7,
                skeletons: 10,
                intervals: 10,
                currency: 20,
                direction: .leftToRight,
                times: 7,
                joints: 10,
                clocks: 10,
                periods: 13,
                periodRules: 8,
                zones: 0
            )

        case "chr":
            Unicode.CLDR.Record(
                months: [52, 53, 54, 52, 53, 54],
                days: [38, 39, 40, 41, 38, 39, 40, 41],
                eras: [26, 27, 26],
                dates: 11,
                numbers: 1,
                skeletons: 11,
                intervals: 11,
                currency: 21,
                direction: .leftToRight,
                times: 2,
                joints: 11,
                clocks: 0,
                periods: 14,
                periodRules: 9,
                zones: 0
            )

        case "cs":
            Unicode.CLDR.Record(
                months: [55, 1, 56, 55, 1, 57],
                days: [42, 43, 42, 44, 42, 43, 42, 44],
                eras: [28, 29, 30],
                dates: 12,
                numbers: 0,
                skeletons: 12,
                intervals: 12,
                currency: 22,
                direction: .leftToRight,
                times: 8,
                joints: 12,
                clocks: 11,
                periods: 15,
                periodRules: 10,
                zones: 6
            )

        case "cv":
            Unicode.CLDR.Record(
                months: [58, 59, 60, 58, 59, 60],
                days: [45, 46, 45, 47, 45, 46, 45, 47],
                eras: [31, 32, 31],
                dates: 13,
                numbers: 10,
                skeletons: 13,
                intervals: 13,
                currency: 23,
                direction: .leftToRight,
                times: 9,
                joints: 13,
                clocks: 12,
                periods: 16,
                periodRules: 0,
                zones: 7
            )

        case "cy":
            Unicode.CLDR.Record(
                months: [61, 62, 63, 64, 62, 63],
                days: [48, 49, 50, 51, 52, 49, 50, 51],
                eras: [33, 34, 35],
                dates: 14,
                numbers: 1,
                skeletons: 14,
                intervals: 14,
                currency: 24,
                direction: .leftToRight,
                times: 0,
                joints: 14,
                clocks: 13,
                periods: 17,
                periodRules: 11,
                zones: 0
            )

        case "da", "da-GL":
            Unicode.CLDR.Record(
                months: [65, 3, 66, 65, 3, 66],
                days: [53, 54, 55, 56, 53, 54, 55, 56],
                eras: [36, 37, 38],
                dates: 15,
                numbers: 7,
                skeletons: 15,
                intervals: 15,
                currency: 25,
                direction: .leftToRight,
                times: 10,
                joints: 15,
                clocks: 14,
                periods: 18,
                periodRules: 12,
                zones: 8
            )

        case "de", "de-BE":
            Unicode.CLDR.Record(
                months: [67, 3, 68, 69, 3, 68],
                days: [57, 58, 57, 59, 60, 58, 57, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 7,
                skeletons: 16,
                intervals: 16,
                currency: 26,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "de-AT":
            Unicode.CLDR.Record(
                months: [70, 3, 71, 72, 3, 71],
                days: [57, 58, 57, 59, 60, 58, 57, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 0,
                skeletons: 16,
                intervals: 16,
                currency: 27,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "de-CH":
            Unicode.CLDR.Record(
                months: [67, 3, 68, 69, 3, 68],
                days: [57, 58, 60, 59, 60, 58, 60, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 11,
                skeletons: 17,
                intervals: 17,
                currency: 28,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "de-IT":
            Unicode.CLDR.Record(
                months: [70, 3, 71, 72, 3, 71],
                days: [57, 58, 57, 59, 60, 58, 57, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 7,
                skeletons: 16,
                intervals: 16,
                currency: 26,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "de-LI":
            Unicode.CLDR.Record(
                months: [67, 3, 68, 69, 3, 68],
                days: [57, 58, 57, 59, 60, 58, 57, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 11,
                skeletons: 16,
                intervals: 16,
                currency: 29,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "de-LU":
            Unicode.CLDR.Record(
                months: [67, 3, 68, 69, 3, 68],
                days: [57, 58, 57, 59, 60, 58, 57, 59],
                eras: [39, 39, 39],
                dates: 16,
                numbers: 7,
                skeletons: 16,
                intervals: 16,
                currency: 30,
                direction: .leftToRight,
                times: 0,
                joints: 16,
                clocks: 15,
                periods: 19,
                periodRules: 13,
                zones: 0
            )

        case "dsb":
            Unicode.CLDR.Record(
                months: [73, 46, 74, 75, 46, 76],
                days: [61, 62, 63, 64, 61, 62, 63, 64],
                eras: [40, 41, 40],
                dates: 17,
                numbers: 7,
                skeletons: 18,
                intervals: 18,
                currency: 31,
                direction: .leftToRight,
                times: 3,
                joints: 17,
                clocks: 16,
                periods: 20,
                periodRules: 0,
                zones: 0
            )

        case "el", "el-CY":
            Unicode.CLDR.Record(
                months: [77, 78, 79, 80, 78, 81],
                days: [65, 66, 67, 68, 65, 66, 67, 68],
                eras: [42, 43, 42],
                dates: 18,
                numbers: 7,
                skeletons: 19,
                intervals: 19,
                currency: 32,
                direction: .leftToRight,
                times: 1,
                joints: 18,
                clocks: 17,
                periods: 21,
                periodRules: 14,
                zones: 0
            )

        case "el-polyton":
            Unicode.CLDR.Record(
                months: [82, 78, 83, 80, 78, 84],
                days: [65, 66, 67, 68, 65, 66, 67, 68],
                eras: [42, 43, 42],
                dates: 18,
                numbers: 7,
                skeletons: 19,
                intervals: 19,
                currency: 32,
                direction: .leftToRight,
                times: 1,
                joints: 18,
                clocks: 17,
                periods: 21,
                periodRules: 14,
                zones: 0
            )

        case "en", "en-AS", "en-GU", "en-MH", "en-MP", "en-PH", "en-PR", "en-UM", "en-VI":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 85, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 11,
                numbers: 1,
                skeletons: 20,
                intervals: 20,
                currency: 33,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 22,
                periodRules: 15,
                zones: 0
            )

        case "en-001", "en-CY", "en-FM", "en-PW", "en-SD", "en-TC", "en-VG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 34,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-150":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-AE":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 85, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 22,
                intervals: 22,
                currency: 33,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 19,
                periods: 22,
                periodRules: 15,
                zones: 0
            )

        case "en-AG", "en-DM", "en-GD", "en-KN", "en-LC", "en-VC":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 36,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-AI", "en-MS":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 36,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-AT":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 7,
                skeletons: 21,
                intervals: 21,
                currency: 37,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-AU":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 20,
                numbers: 1,
                skeletons: 23,
                intervals: 23,
                currency: 38,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 24,
                periodRules: 15,
                zones: 0
            )

        case "en-BB":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 39,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-BE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 21,
                numbers: 7,
                skeletons: 24,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-BI":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 85, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 11,
                numbers: 1,
                skeletons: 20,
                intervals: 20,
                currency: 40,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 22,
                periodRules: 15,
                zones: 0
            )

        case "en-BM":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 41,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-BS":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 42,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-BW":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 22,
                numbers: 1,
                skeletons: 25,
                intervals: 21,
                currency: 43,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-BZ":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 23,
                numbers: 1,
                skeletons: 26,
                intervals: 21,
                currency: 44,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-CA":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 85, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 24,
                numbers: 1,
                skeletons: 27,
                intervals: 24,
                currency: 45,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 25,
                periodRules: 15,
                zones: 0
            )

        case "en-CC", "en-CX", "en-NF", "en-NR", "en-TV":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 46,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-CH":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 25,
                numbers: 11,
                skeletons: 28,
                intervals: 21,
                currency: 47,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-CK", "en-NU", "en-PN", "en-TK":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 48,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-CM", "en-DG", "en-GG", "en-GS", "en-IM", "en-IO", "en-JE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 34,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-CZ", "en-EE", "en-HU", "en-LT", "en-LV", "en-PT", "en-SK", "en-UA":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 0,
                skeletons: 21,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-DE", "en-ES", "en-IT", "en-PL", "en-RO", "en-SI":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 7,
                skeletons: 21,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-DK":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 7,
                skeletons: 21,
                intervals: 21,
                currency: 49,
                direction: .leftToRight,
                times: 10,
                joints: 19,
                clocks: 20,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-ER":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 50,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-FI":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 0,
                skeletons: 21,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 11,
                joints: 19,
                clocks: 21,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-FJ":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 51,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-FK":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 52,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-FR":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 12,
                skeletons: 21,
                intervals: 21,
                currency: 35,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GB":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 29,
                intervals: 25,
                currency: 34,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 12,
                skeletons: 21,
                intervals: 21,
                currency: 53,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GH":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 54,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GI":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 55,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GM":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 56,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-GY":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 57,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-HK":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 26,
                numbers: 1,
                skeletons: 30,
                intervals: 26,
                currency: 34,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-ID":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 7,
                skeletons: 21,
                intervals: 21,
                currency: 58,
                direction: .leftToRight,
                times: 10,
                joints: 19,
                clocks: 22,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-IE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 2,
                numbers: 1,
                skeletons: 31,
                intervals: 27,
                currency: 34,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 26,
                periodRules: 15,
                zones: 0
            )

        case "en-IL":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 34,
                direction: .leftToRight,
                times: 3,
                joints: 19,
                clocks: 23,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-IN":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 14,
                numbers: 9,
                skeletons: 32,
                intervals: 28,
                currency: 59,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 24,
                periods: 22,
                periodRules: 15,
                zones: 0
            )

        case "en-JM":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 60,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-JP":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 85, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 27,
                numbers: 1,
                skeletons: 33,
                intervals: 29,
                currency: 33,
                direction: .leftToRight,
                times: 3,
                joints: 19,
                clocks: 25,
                periods: 22,
                periodRules: 15,
                zones: 0
            )

        case "en-KE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 61,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-KI":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 46,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-KY":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 62,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-LR":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 63,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-LS":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 64,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 65,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MO":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 66,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MT":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 28,
                numbers: 1,
                skeletons: 34,
                intervals: 21,
                currency: 67,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MU":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 68,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MV":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 29,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 69,
                direction: .leftToRight,
                times: 0,
                joints: 20,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MW":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 70,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-MY":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 71,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-NA":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 72,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-NG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 73,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-NL":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 7,
                skeletons: 21,
                intervals: 21,
                currency: 74,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-NO":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 0,
                skeletons: 21,
                intervals: 21,
                currency: 75,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-NZ":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 35,
                intervals: 30,
                currency: 48,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-PG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 76,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-PK":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 30,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 77,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-RW":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 78,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SB":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 79,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SC":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 80,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SE":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 31,
                numbers: 0,
                skeletons: 36,
                intervals: 21,
                currency: 81,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 20,
                numbers: 1,
                skeletons: 21,
                intervals: 31,
                currency: 82,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SH":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 83,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SL":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 84,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SS":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 85,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SX":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 86,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-SZ":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 87,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-TO":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 88,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-TT":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 89,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-TZ":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 90,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-UG":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 91,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-VU":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 92,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-WS":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 93,
                direction: .leftToRight,
                times: 1,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-ZA":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 32,
                numbers: 0,
                skeletons: 37,
                intervals: 21,
                currency: 64,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-ZM":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 19,
                numbers: 1,
                skeletons: 21,
                intervals: 21,
                currency: 94,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "en-ZW":
            Unicode.CLDR.Record(
                months: [87, 3, 86, 87, 3, 86],
                days: [0, 1, 69, 70, 0, 1, 69, 70],
                eras: [26, 44, 45],
                dates: 33,
                numbers: 1,
                skeletons: 38,
                intervals: 21,
                currency: 34,
                direction: .leftToRight,
                times: 0,
                joints: 19,
                clocks: 18,
                periods: 23,
                periodRules: 15,
                zones: 0
            )

        case "es", "es-EA", "es-IC":
            Unicode.CLDR.Record(
                months: [88, 89, 90, 88, 89, 90],
                days: [71, 72, 73, 74, 71, 72, 73, 74],
                eras: [46, 47, 46],
                dates: 34,
                numbers: 13,
                skeletons: 39,
                intervals: 32,
                currency: 95,
                direction: .leftToRight,
                times: 7,
                joints: 21,
                clocks: 26,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-419":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 96,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 28,
                periodRules: 16,
                zones: 0
            )

        case "es-AR":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 7,
                skeletons: 41,
                intervals: 34,
                currency: 97,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 28,
                periods: 29,
                periodRules: 16,
                zones: 0
            )

        case "es-BO":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 35,
                numbers: 7,
                skeletons: 40,
                intervals: 33,
                currency: 98,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-BR":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 99,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 27,
                periods: 28,
                periodRules: 16,
                zones: 0
            )

        case "es-BZ":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 100,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 27,
                periods: 28,
                periodRules: 16,
                zones: 0
            )

        case "es-CL":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 92, 89, 90],
                days: [71, 75, 76, 74, 71, 75, 76, 74],
                eras: [48, 47, 48],
                dates: 36,
                numbers: 7,
                skeletons: 42,
                intervals: 35,
                currency: 101,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-CO":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 92, 89, 90],
                days: [71, 77, 73, 74, 71, 78, 73, 74],
                eras: [48, 47, 48],
                dates: 37,
                numbers: 7,
                skeletons: 43,
                intervals: 36,
                currency: 102,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 29,
                periods: 30,
                periodRules: 17,
                zones: 0
            )

        case "es-CR":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 0,
                skeletons: 40,
                intervals: 33,
                currency: 103,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-CU":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 104,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 28,
                periodRules: 16,
                zones: 0
            )

        case "es-DO":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 44,
                intervals: 33,
                currency: 105,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 31,
                periodRules: 16,
                zones: 0
            )

        case "es-EC":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 7,
                skeletons: 40,
                intervals: 33,
                currency: 106,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-GQ":
            Unicode.CLDR.Record(
                months: [88, 89, 90, 88, 89, 90],
                days: [71, 72, 73, 74, 71, 72, 73, 74],
                eras: [46, 47, 46],
                dates: 34,
                numbers: 13,
                skeletons: 39,
                intervals: 32,
                currency: 107,
                direction: .leftToRight,
                times: 7,
                joints: 21,
                clocks: 26,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-GT":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 37,
                numbers: 1,
                skeletons: 40,
                intervals: 37,
                currency: 108,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-HN":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 38,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 109,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-MX":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 39,
                numbers: 1,
                skeletons: 45,
                intervals: 38,
                currency: 110,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 30,
                periods: 32,
                periodRules: 16,
                zones: 0
            )

        case "es-NI":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 111,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-PA":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 40,
                numbers: 1,
                skeletons: 46,
                intervals: 39,
                currency: 112,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 33,
                periodRules: 16,
                zones: 0
            )

        case "es-PE":
            Unicode.CLDR.Record(
                months: [93, 89, 94, 95, 89, 96],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 41,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 113,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-PH":
            Unicode.CLDR.Record(
                months: [88, 89, 90, 88, 89, 90],
                days: [71, 72, 73, 74, 71, 72, 73, 74],
                eras: [46, 47, 46],
                dates: 34,
                numbers: 13,
                skeletons: 39,
                intervals: 32,
                currency: 114,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 26,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-PR":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 40,
                numbers: 1,
                skeletons: 46,
                intervals: 33,
                currency: 115,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-PY":
            Unicode.CLDR.Record(
                months: [92, 89, 90, 91, 89, 90],
                days: [71, 75, 79, 74, 71, 75, 80, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 7,
                skeletons: 40,
                intervals: 40,
                currency: 116,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-SV":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 1,
                skeletons: 40,
                intervals: 33,
                currency: 115,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-US":
            Unicode.CLDR.Record(
                months: [91, 89, 90, 91, 89, 90],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 42,
                numbers: 1,
                skeletons: 47,
                intervals: 41,
                currency: 117,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 30,
                periods: 28,
                periodRules: 16,
                zones: 0
            )

        case "es-UY":
            Unicode.CLDR.Record(
                months: [93, 89, 94, 95, 89, 96],
                days: [71, 75, 73, 74, 71, 75, 73, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 7,
                skeletons: 40,
                intervals: 33,
                currency: 118,
                direction: .leftToRight,
                times: 0,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "es-VE":
            Unicode.CLDR.Record(
                months: [92, 89, 90, 91, 89, 90],
                days: [71, 75, 80, 74, 71, 75, 80, 74],
                eras: [48, 47, 48],
                dates: 34,
                numbers: 7,
                skeletons: 40,
                intervals: 33,
                currency: 119,
                direction: .leftToRight,
                times: 1,
                joints: 21,
                clocks: 27,
                periods: 27,
                periodRules: 16,
                zones: 0
            )

        case "et":
            Unicode.CLDR.Record(
                months: [97, 98, 99, 97, 98, 99],
                days: [81, 81, 81, 82, 81, 81, 81, 82],
                eras: [49, 50, 49],
                dates: 43,
                numbers: 14,
                skeletons: 48,
                intervals: 42,
                currency: 120,
                direction: .leftToRight,
                times: 0,
                joints: 22,
                clocks: 31,
                periods: 34,
                periodRules: 18,
                zones: 9
            )

        case "eu":
            Unicode.CLDR.Record(
                months: [100, 101, 102, 100, 101, 102],
                days: [83, 84, 83, 85, 83, 84, 83, 85],
                eras: [51, 52, 53],
                dates: 44,
                numbers: 15,
                skeletons: 49,
                intervals: 43,
                currency: 121,
                direction: .leftToRight,
                times: 9,
                joints: 23,
                clocks: 32,
                periods: 35,
                periodRules: 19,
                zones: 10
            )

        case "fa":
            Unicode.CLDR.Record(
                months: [103, 104, 103, 103, 104, 103],
                days: [86, 87, 88, 86, 86, 87, 88, 86],
                eras: [54, 55, 56],
                dates: 45,
                numbers: 16,
                skeletons: 50,
                intervals: 44,
                currency: 122,
                direction: .rightToLeft,
                times: 12,
                joints: 24,
                clocks: 33,
                periods: 36,
                periodRules: 20,
                zones: 11
            )

        case "fa-AF":
            Unicode.CLDR.Record(
                months: [105, 106, 107, 107, 106, 107],
                days: [86, 87, 88, 86, 86, 87, 88, 86],
                eras: [54, 55, 56],
                dates: 45,
                numbers: 16,
                skeletons: 51,
                intervals: 44,
                currency: 123,
                direction: .rightToLeft,
                times: 12,
                joints: 24,
                clocks: 34,
                periods: 37,
                periodRules: 20,
                zones: 12
            )

        case "fi":
            Unicode.CLDR.Record(
                months: [108, 109, 110, 108, 109, 111],
                days: [89, 90, 89, 91, 89, 90, 89, 92],
                eras: [57, 58, 59],
                dates: 46,
                numbers: 17,
                skeletons: 52,
                intervals: 45,
                currency: 124,
                direction: .leftToRight,
                times: 11,
                joints: 25,
                clocks: 35,
                periods: 38,
                periodRules: 21,
                zones: 13
            )

        case "fil":
            Unicode.CLDR.Record(
                months: [112, 112, 113, 112, 114, 113],
                days: [93, 93, 93, 94, 93, 93, 93, 94],
                eras: [26, 44, 26],
                dates: 11,
                numbers: 1,
                skeletons: 53,
                intervals: 46,
                currency: 125,
                direction: .leftToRight,
                times: 1,
                joints: 26,
                clocks: 18,
                periods: 39,
                periodRules: 22,
                zones: 0
            )

        case "fr", "fr-BF", "fr-BJ", "fr-BL", "fr-CF", "fr-CG", "fr-CI", "fr-GA", "fr-GF", "fr-GP", "fr-GQ",
            "fr-MC", "fr-MF", "fr-MQ", "fr-NC", "fr-NE", "fr-PF", "fr-PM", "fr-TG", "fr-WF", "fr-YT":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-BE":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 47,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 13,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-BI":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 127,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-CA":
            Unicode.CLDR.Record(
                months: [117, 3, 116, 117, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 48,
                numbers: 0,
                skeletons: 55,
                intervals: 48,
                currency: 128,
                direction: .leftToRight,
                times: 14,
                joints: 27,
                clocks: 36,
                periods: 41,
                periodRules: 23,
                zones: 14
            )

        case "fr-CD":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 49,
                currency: 129,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 42,
                periodRules: 23,
                zones: 14
            )

        case "fr-CH":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 5,
                numbers: 18,
                skeletons: 56,
                intervals: 50,
                currency: 126,
                direction: .leftToRight,
                times: 15,
                joints: 27,
                clocks: 18,
                periods: 43,
                periodRules: 23,
                zones: 14
            )

        case "fr-CM":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 37,
                periods: 44,
                periodRules: 23,
                zones: 14
            )

        case "fr-DJ":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 130,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-DZ":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 131,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-GN":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 132,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-HT":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 133,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 45,
                periodRules: 23,
                zones: 14
            )

        case "fr-KM":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 134,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-LU":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 7,
                skeletons: 54,
                intervals: 47,
                currency: 135,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-MA":
            Unicode.CLDR.Record(
                months: [118, 3, 116, 118, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 7,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 46,
                periodRules: 23,
                zones: 14
            )

        case "fr-MG":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 136,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-ML":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 0,
                joints: 28,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-MR":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 137,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-MU":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 138,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-RE", "fr-SN":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 47,
                periodRules: 23,
                zones: 14
            )

        case "fr-RW":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 1,
                skeletons: 54,
                intervals: 47,
                currency: 139,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-SC":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 140,
                direction: .leftToRight,
                times: 0,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-SY":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 141,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-TD":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 126,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-TN":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 142,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "fr-VU":
            Unicode.CLDR.Record(
                months: [115, 3, 116, 115, 3, 116],
                days: [95, 75, 96, 97, 95, 75, 96, 97],
                eras: [60, 61, 60],
                dates: 2,
                numbers: 12,
                skeletons: 54,
                intervals: 47,
                currency: 143,
                direction: .leftToRight,
                times: 1,
                joints: 27,
                clocks: 18,
                periods: 40,
                periodRules: 23,
                zones: 14
            )

        case "ga", "ga-GB":
            Unicode.CLDR.Record(
                months: [119, 120, 121, 119, 120, 121],
                days: [98, 99, 100, 101, 98, 99, 100, 101],
                eras: [62, 63, 62],
                dates: 18,
                numbers: 19,
                skeletons: 57,
                intervals: 51,
                currency: 144,
                direction: .leftToRight,
                times: 0,
                joints: 29,
                clocks: 18,
                periods: 48,
                periodRules: 0,
                zones: 15
            )

        case "gd":
            Unicode.CLDR.Record(
                months: [122, 123, 124, 122, 123, 125],
                days: [102, 103, 104, 105, 102, 103, 104, 105],
                eras: [62, 64, 65],
                dates: 49,
                numbers: 1,
                skeletons: 58,
                intervals: 52,
                currency: 145,
                direction: .leftToRight,
                times: 0,
                joints: 30,
                clocks: 38,
                periods: 49,
                periodRules: 0,
                zones: 0
            )

        case "gl":
            Unicode.CLDR.Record(
                months: [126, 127, 128, 126, 129, 128],
                days: [106, 107, 108, 109, 106, 110, 108, 109],
                eras: [48, 66, 48],
                dates: 50,
                numbers: 0,
                skeletons: 59,
                intervals: 53,
                currency: 146,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 39,
                periods: 50,
                periodRules: 24,
                zones: 0
            )

        case "gu":
            Unicode.CLDR.Record(
                months: [130, 131, 132, 130, 131, 132],
                days: [111, 112, 112, 113, 111, 112, 112, 113],
                eras: [67, 68, 69],
                dates: 8,
                numbers: 9,
                skeletons: 60,
                intervals: 54,
                currency: 147,
                direction: .leftToRight,
                times: 16,
                joints: 0,
                clocks: 0,
                periods: 51,
                periodRules: 25,
                zones: 0
            )

        case "ha", "ha-NE":
            Unicode.CLDR.Record(
                months: [133, 134, 135, 133, 134, 135],
                days: [114, 115, 116, 117, 114, 115, 116, 117],
                eras: [70, 71, 70],
                dates: 51,
                numbers: 1,
                skeletons: 61,
                intervals: 55,
                currency: 148,
                direction: .leftToRight,
                times: 0,
                joints: 31,
                clocks: 40,
                periods: 52,
                periodRules: 0,
                zones: 0
            )

        case "ha-GH":
            Unicode.CLDR.Record(
                months: [133, 134, 135, 133, 134, 135],
                days: [114, 115, 116, 117, 114, 115, 116, 117],
                eras: [70, 71, 70],
                dates: 51,
                numbers: 1,
                skeletons: 61,
                intervals: 55,
                currency: 149,
                direction: .leftToRight,
                times: 1,
                joints: 31,
                clocks: 40,
                periods: 52,
                periodRules: 0,
                zones: 0
            )

        case "he":
            Unicode.CLDR.Record(
                months: [136, 1, 137, 136, 1, 137],
                days: [118, 119, 119, 120, 118, 119, 119, 120],
                eras: [72, 73, 74],
                dates: 52,
                numbers: 20,
                skeletons: 62,
                intervals: 56,
                currency: 150,
                direction: .rightToLeft,
                times: 3,
                joints: 32,
                clocks: 41,
                periods: 53,
                periodRules: 26,
                zones: 16
            )

        case "hi":
            Unicode.CLDR.Record(
                months: [138, 139, 140, 138, 139, 140],
                days: [121, 122, 122, 123, 121, 122, 122, 123],
                eras: [75, 76, 75],
                dates: 20,
                numbers: 9,
                skeletons: 63,
                intervals: 57,
                currency: 151,
                direction: .leftToRight,
                times: 2,
                joints: 33,
                clocks: 42,
                periods: 54,
                periodRules: 25,
                zones: 0
            )

        case "hi-Latn":
            Unicode.CLDR.Record(
                months: [85, 3, 86, 87, 3, 86],
                days: [124, 125, 126, 127, 124, 125, 126, 127],
                eras: [26, 44, 45],
                dates: 53,
                numbers: 9,
                skeletons: 64,
                intervals: 58,
                currency: 59,
                direction: .leftToRight,
                times: 1,
                joints: 34,
                clocks: 43,
                periods: 55,
                periodRules: 27,
                zones: 0
            )

        case "hr":
            Unicode.CLDR.Record(
                months: [141, 142, 143, 141, 142, 144],
                days: [32, 33, 32, 34, 32, 35, 32, 34],
                eras: [77, 78, 79],
                dates: 54,
                numbers: 15,
                skeletons: 65,
                intervals: 59,
                currency: 152,
                direction: .leftToRight,
                times: 17,
                joints: 35,
                clocks: 44,
                periods: 56,
                periodRules: 7,
                zones: 17
            )

        case "hr-BA":
            Unicode.CLDR.Record(
                months: [141, 142, 143, 141, 142, 144],
                days: [32, 33, 32, 34, 32, 33, 32, 34],
                eras: [77, 78, 79],
                dates: 55,
                numbers: 15,
                skeletons: 65,
                intervals: 59,
                currency: 153,
                direction: .leftToRight,
                times: 17,
                joints: 35,
                clocks: 44,
                periods: 56,
                periodRules: 7,
                zones: 17
            )

        case "hsb":
            Unicode.CLDR.Record(
                months: [145, 46, 146, 147, 46, 148],
                days: [128, 129, 130, 131, 128, 129, 130, 131],
                eras: [80, 81, 80],
                dates: 17,
                numbers: 7,
                skeletons: 18,
                intervals: 18,
                currency: 31,
                direction: .leftToRight,
                times: 18,
                joints: 36,
                clocks: 45,
                periods: 57,
                periodRules: 0,
                zones: 0
            )

        case "hu":
            Unicode.CLDR.Record(
                months: [149, 150, 151, 149, 150, 151],
                days: [132, 133, 132, 134, 132, 133, 132, 134],
                eras: [82, 83, 84],
                dates: 56,
                numbers: 8,
                skeletons: 66,
                intervals: 60,
                currency: 154,
                direction: .leftToRight,
                times: 3,
                joints: 0,
                clocks: 46,
                periods: 58,
                periodRules: 28,
                zones: 0
            )

        case "hy":
            Unicode.CLDR.Record(
                months: [152, 153, 154, 152, 153, 155],
                days: [135, 136, 137, 138, 135, 136, 137, 138],
                eras: [85, 86, 85],
                dates: 57,
                numbers: 21,
                skeletons: 67,
                intervals: 61,
                currency: 155,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 47,
                periods: 59,
                periodRules: 2,
                zones: 0
            )

        case "id":
            Unicode.CLDR.Record(
                months: [156, 3, 157, 156, 3, 157],
                days: [139, 140, 139, 141, 139, 140, 139, 141],
                eras: [87, 88, 87],
                dates: 58,
                numbers: 7,
                skeletons: 68,
                intervals: 62,
                currency: 156,
                direction: .leftToRight,
                times: 10,
                joints: 37,
                clocks: 22,
                periods: 60,
                periodRules: 29,
                zones: 8
            )

        case "ig":
            Unicode.CLDR.Record(
                months: [158, 159, 160, 158, 159, 160],
                days: [142, 1, 142, 143, 142, 1, 142, 143],
                eras: [26, 89, 26],
                dates: 20,
                numbers: 1,
                skeletons: 69,
                intervals: 63,
                currency: 157,
                direction: .leftToRight,
                times: 0,
                joints: 38,
                clocks: 0,
                periods: 61,
                periodRules: 0,
                zones: 0
            )

        case "is":
            Unicode.CLDR.Record(
                months: [161, 162, 163, 161, 162, 163],
                days: [144, 145, 146, 147, 144, 145, 146, 147],
                eras: [36, 90, 91],
                dates: 59,
                numbers: 7,
                skeletons: 70,
                intervals: 64,
                currency: 158,
                direction: .leftToRight,
                times: 0,
                joints: 39,
                clocks: 48,
                periods: 62,
                periodRules: 2,
                zones: 0
            )

        case "it", "it-SM", "it-VA":
            Unicode.CLDR.Record(
                months: [164, 165, 166, 164, 165, 166],
                days: [148, 149, 148, 150, 148, 149, 148, 150],
                eras: [48, 92, 24],
                dates: 60,
                numbers: 13,
                skeletons: 71,
                intervals: 65,
                currency: 159,
                direction: .leftToRight,
                times: 0,
                joints: 40,
                clocks: 18,
                periods: 63,
                periodRules: 2,
                zones: 0
            )

        case "it-CH":
            Unicode.CLDR.Record(
                months: [164, 165, 166, 164, 165, 166],
                days: [148, 149, 148, 150, 148, 149, 148, 150],
                eras: [48, 92, 24],
                dates: 5,
                numbers: 22,
                skeletons: 71,
                intervals: 65,
                currency: 160,
                direction: .leftToRight,
                times: 0,
                joints: 40,
                clocks: 18,
                periods: 63,
                periodRules: 2,
                zones: 0
            )

        case "ja":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [151, 151, 151, 152, 151, 151, 151, 152],
                eras: [93, 93, 26],
                dates: 61,
                numbers: 1,
                skeletons: 72,
                intervals: 66,
                currency: 161,
                direction: .leftToRight,
                times: 19,
                joints: 0,
                clocks: 49,
                periods: 64,
                periodRules: 30,
                zones: 0
            )

        case "jv":
            Unicode.CLDR.Record(
                months: [168, 3, 157, 168, 3, 157],
                days: [153, 154, 153, 155, 153, 154, 153, 155],
                eras: [87, 94, 87],
                dates: 62,
                numbers: 7,
                skeletons: 73,
                intervals: 67,
                currency: 162,
                direction: .leftToRight,
                times: 0,
                joints: 41,
                clocks: 18,
                periods: 65,
                periodRules: 0,
                zones: 0
            )

        case "ka":
            Unicode.CLDR.Record(
                months: [169, 170, 171, 169, 170, 171],
                days: [156, 157, 158, 159, 156, 157, 158, 159],
                eras: [95, 96, 95],
                dates: 63,
                numbers: 23,
                skeletons: 74,
                intervals: 68,
                currency: 163,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 50,
                periods: 66,
                periodRules: 31,
                zones: 0
            )

        case "kk", "kk-Cyrl", "kk-KZ":
            Unicode.CLDR.Record(
                months: [172, 173, 174, 172, 173, 175],
                days: [160, 161, 160, 162, 160, 161, 160, 162],
                eras: [97, 98, 97],
                dates: 64,
                numbers: 24,
                skeletons: 75,
                intervals: 69,
                currency: 164,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 51,
                periods: 67,
                periodRules: 32,
                zones: 0
            )

        case "kk-Arab":
            Unicode.CLDR.Record(
                months: [176, 1, 176, 176, 1, 176],
                days: [163, 164, 165, 166, 163, 164, 165, 166],
                eras: [99, 100, 99],
                dates: 65,
                numbers: 25,
                skeletons: 76,
                intervals: 70,
                currency: 165,
                direction: .rightToLeft,
                times: 0,
                joints: 42,
                clocks: 52,
                periods: 68,
                periodRules: 32,
                zones: 0
            )

        case "km":
            Unicode.CLDR.Record(
                months: [177, 178, 177, 177, 178, 177],
                days: [167, 168, 169, 170, 167, 168, 169, 171],
                eras: [101, 102, 101],
                dates: 18,
                numbers: 1,
                skeletons: 77,
                intervals: 71,
                currency: 166,
                direction: .leftToRight,
                times: 2,
                joints: 43,
                clocks: 0,
                periods: 69,
                periodRules: 15,
                zones: 18
            )

        case "kn":
            Unicode.CLDR.Record(
                months: [179, 180, 181, 179, 180, 181],
                days: [172, 173, 172, 174, 172, 173, 172, 174],
                eras: [103, 104, 103],
                dates: 66,
                numbers: 1,
                skeletons: 78,
                intervals: 72,
                currency: 167,
                direction: .leftToRight,
                times: 16,
                joints: 44,
                clocks: 0,
                periods: 70,
                periodRules: 33,
                zones: 0
            )

        case "ko", "ko-KP":
            Unicode.CLDR.Record(
                months: [182, 182, 182, 182, 182, 182],
                days: [175, 175, 175, 176, 175, 175, 175, 176],
                eras: [26, 105, 26],
                dates: 67,
                numbers: 1,
                skeletons: 79,
                intervals: 73,
                currency: 168,
                direction: .leftToRight,
                times: 20,
                joints: 0,
                clocks: 53,
                periods: 71,
                periodRules: 34,
                zones: 0
            )

        case "ko-CN":
            Unicode.CLDR.Record(
                months: [182, 182, 182, 182, 182, 182],
                days: [175, 175, 175, 176, 175, 175, 175, 176],
                eras: [26, 105, 26],
                dates: 67,
                numbers: 1,
                skeletons: 79,
                intervals: 73,
                currency: 168,
                direction: .leftToRight,
                times: 21,
                joints: 0,
                clocks: 53,
                periods: 71,
                periodRules: 34,
                zones: 0
            )

        case "kok", "kok-Deva":
            Unicode.CLDR.Record(
                months: [183, 184, 185, 186, 184, 185],
                days: [177, 178, 179, 177, 177, 180, 181, 177],
                eras: [106, 107, 108],
                dates: 68,
                numbers: 9,
                skeletons: 80,
                intervals: 74,
                currency: 169,
                direction: .leftToRight,
                times: 2,
                joints: 45,
                clocks: 54,
                periods: 72,
                periodRules: 25,
                zones: 0
            )

        case "ky":
            Unicode.CLDR.Record(
                months: [187, 188, 189, 190, 188, 191],
                days: [182, 183, 184, 185, 182, 183, 184, 185],
                eras: [109, 110, 109],
                dates: 69,
                numbers: 26,
                skeletons: 81,
                intervals: 75,
                currency: 170,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 18,
                periods: 73,
                periodRules: 32,
                zones: 0
            )

        case "lo":
            Unicode.CLDR.Record(
                months: [192, 1, 193, 192, 1, 193],
                days: [186, 187, 188, 189, 186, 187, 188, 189],
                eras: [111, 112, 111],
                dates: 26,
                numbers: 27,
                skeletons: 82,
                intervals: 76,
                currency: 171,
                direction: .leftToRight,
                times: 22,
                joints: 13,
                clocks: 55,
                periods: 74,
                periodRules: 35,
                zones: 0
            )

        case "lt":
            Unicode.CLDR.Record(
                months: [194, 195, 196, 194, 195, 197],
                days: [190, 191, 192, 193, 190, 191, 192, 193],
                eras: [113, 114, 113],
                dates: 70,
                numbers: 28,
                skeletons: 83,
                intervals: 77,
                currency: 172,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 56,
                periods: 75,
                periodRules: 2,
                zones: 19
            )

        case "lv":
            Unicode.CLDR.Record(
                months: [198, 3, 199, 198, 3, 199],
                days: [194, 195, 196, 197, 198, 195, 196, 199],
                eras: [115, 116, 115],
                dates: 71,
                numbers: 29,
                skeletons: 84,
                intervals: 78,
                currency: 173,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 57,
                periods: 76,
                periodRules: 36,
                zones: 0
            )

        case "mk":
            Unicode.CLDR.Record(
                months: [200, 201, 202, 200, 201, 202],
                days: [200, 25, 200, 201, 200, 25, 200, 201],
                eras: [117, 118, 117],
                dates: 72,
                numbers: 7,
                skeletons: 85,
                intervals: 79,
                currency: 174,
                direction: .leftToRight,
                times: 0,
                joints: 46,
                clocks: 58,
                periods: 77,
                periodRules: 37,
                zones: 0
            )

        case "ml":
            Unicode.CLDR.Record(
                months: [203, 204, 205, 203, 204, 205],
                days: [202, 203, 204, 205, 202, 204, 204, 206],
                eras: [119, 120, 119],
                dates: 73,
                numbers: 9,
                skeletons: 86,
                intervals: 80,
                currency: 175,
                direction: .leftToRight,
                times: 23,
                joints: 47,
                clocks: 59,
                periods: 78,
                periodRules: 38,
                zones: 0
            )

        case "mn":
            Unicode.CLDR.Record(
                months: [206, 207, 208, 206, 207, 209],
                days: [207, 207, 207, 208, 207, 207, 207, 209],
                eras: [121, 122, 121],
                dates: 74,
                numbers: 1,
                skeletons: 87,
                intervals: 81,
                currency: 176,
                direction: .leftToRight,
                times: 9,
                joints: 0,
                clocks: 60,
                periods: 79,
                periodRules: 32,
                zones: 7
            )

        case "mr":
            Unicode.CLDR.Record(
                months: [210, 184, 211, 210, 184, 211],
                days: [210, 122, 122, 211, 210, 122, 122, 211],
                eras: [123, 124, 123],
                dates: 8,
                numbers: 30,
                skeletons: 88,
                intervals: 82,
                currency: 167,
                direction: .leftToRight,
                times: 2,
                joints: 48,
                clocks: 61,
                periods: 80,
                periodRules: 39,
                zones: 20
            )

        case "ms":
            Unicode.CLDR.Record(
                months: [212, 213, 214, 212, 213, 214],
                days: [212, 213, 214, 215, 212, 213, 214, 215],
                eras: [125, 125, 125],
                dates: 75,
                numbers: 1,
                skeletons: 89,
                intervals: 83,
                currency: 177,
                direction: .leftToRight,
                times: 1,
                joints: 49,
                clocks: 18,
                periods: 81,
                periodRules: 40,
                zones: 0
            )

        case "ms-BN":
            Unicode.CLDR.Record(
                months: [212, 213, 214, 212, 213, 214],
                days: [212, 213, 214, 215, 212, 213, 214, 215],
                eras: [125, 125, 125],
                dates: 76,
                numbers: 7,
                skeletons: 89,
                intervals: 83,
                currency: 178,
                direction: .leftToRight,
                times: 1,
                joints: 49,
                clocks: 18,
                periods: 81,
                periodRules: 40,
                zones: 0
            )

        case "ms-ID":
            Unicode.CLDR.Record(
                months: [212, 213, 214, 212, 213, 214],
                days: [212, 213, 214, 215, 212, 213, 214, 215],
                eras: [125, 125, 125],
                dates: 77,
                numbers: 7,
                skeletons: 89,
                intervals: 83,
                currency: 179,
                direction: .leftToRight,
                times: 10,
                joints: 49,
                clocks: 62,
                periods: 81,
                periodRules: 40,
                zones: 8
            )

        case "ms-SG":
            Unicode.CLDR.Record(
                months: [212, 213, 214, 212, 213, 214],
                days: [212, 213, 214, 215, 212, 213, 214, 215],
                eras: [125, 125, 125],
                dates: 75,
                numbers: 1,
                skeletons: 89,
                intervals: 83,
                currency: 180,
                direction: .leftToRight,
                times: 1,
                joints: 49,
                clocks: 18,
                periods: 81,
                periodRules: 40,
                zones: 0
            )

        case "my":
            Unicode.CLDR.Record(
                months: [215, 216, 217, 215, 216, 217],
                days: [216, 217, 218, 216, 216, 217, 218, 216],
                eras: [126, 127, 126],
                dates: 78,
                numbers: 31,
                skeletons: 90,
                intervals: 84,
                currency: 181,
                direction: .leftToRight,
                times: 24,
                joints: 0,
                clocks: 63,
                periods: 82,
                periodRules: 41,
                zones: 21
            )

        case "ne":
            Unicode.CLDR.Record(
                months: [218, 219, 218, 218, 220, 218],
                days: [219, 220, 219, 221, 219, 220, 219, 221],
                eras: [128, 128, 128],
                dates: 79,
                numbers: 30,
                skeletons: 91,
                intervals: 85,
                currency: 182,
                direction: .leftToRight,
                times: 0,
                joints: 50,
                clocks: 0,
                periods: 83,
                periodRules: 42,
                zones: 0
            )

        case "ne-IN":
            Unicode.CLDR.Record(
                months: [218, 219, 218, 218, 220, 218],
                days: [219, 220, 219, 221, 219, 220, 219, 221],
                eras: [128, 128, 128],
                dates: 79,
                numbers: 30,
                skeletons: 91,
                intervals: 85,
                currency: 182,
                direction: .leftToRight,
                times: 2,
                joints: 50,
                clocks: 0,
                periods: 83,
                periodRules: 42,
                zones: 0
            )

        case "nl":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 80,
                numbers: 7,
                skeletons: 92,
                intervals: 86,
                currency: 183,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nl-AW":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 80,
                numbers: 7,
                skeletons: 92,
                intervals: 86,
                currency: 184,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nl-BE":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 81,
                numbers: 7,
                skeletons: 93,
                intervals: 87,
                currency: 183,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nl-BQ":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 80,
                numbers: 7,
                skeletons: 92,
                intervals: 86,
                currency: 185,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nl-CW", "nl-SX":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 80,
                numbers: 7,
                skeletons: 92,
                intervals: 86,
                currency: 186,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nl-SR":
            Unicode.CLDR.Record(
                months: [221, 3, 222, 221, 3, 222],
                days: [222, 223, 222, 224, 222, 223, 222, 224],
                eras: [129, 130, 1],
                dates: 80,
                numbers: 7,
                skeletons: 92,
                intervals: 86,
                currency: 187,
                direction: .leftToRight,
                times: 0,
                joints: 51,
                clocks: 0,
                periods: 84,
                periodRules: 43,
                zones: 0
            )

        case "nn":
            Unicode.CLDR.Record(
                months: [223, 3, 224, 225, 3, 224],
                days: [225, 54, 225, 226, 225, 54, 225, 226],
                eras: [36, 131, 36],
                dates: 82,
                numbers: 28,
                skeletons: 94,
                intervals: 88,
                currency: 188,
                direction: .leftToRight,
                times: 0,
                joints: 52,
                clocks: 18,
                periods: 85,
                periodRules: 44,
                zones: 0
            )

        case "no":
            Unicode.CLDR.Record(
                months: [223, 3, 224, 225, 3, 224],
                days: [227, 54, 55, 56, 227, 54, 55, 56],
                eras: [36, 131, 36],
                dates: 82,
                numbers: 28,
                skeletons: 94,
                intervals: 88,
                currency: 189,
                direction: .leftToRight,
                times: 0,
                joints: 39,
                clocks: 64,
                periods: 86,
                periodRules: 44,
                zones: 0
            )

        case "or":
            Unicode.CLDR.Record(
                months: [226, 227, 226, 226, 227, 226],
                days: [228, 229, 228, 230, 228, 229, 228, 230],
                eras: [26, 132, 26],
                dates: 11,
                numbers: 9,
                skeletons: 95,
                intervals: 89,
                currency: 190,
                direction: .leftToRight,
                times: 2,
                joints: 53,
                clocks: 0,
                periods: 0,
                periodRules: 0,
                zones: 0
            )

        case "pa", "pa-Guru":
            Unicode.CLDR.Record(
                months: [228, 229, 230, 228, 229, 230],
                days: [231, 232, 233, 234, 231, 232, 233, 234],
                eras: [133, 134, 135],
                dates: 20,
                numbers: 9,
                skeletons: 96,
                intervals: 90,
                currency: 191,
                direction: .leftToRight,
                times: 2,
                joints: 54,
                clocks: 65,
                periods: 87,
                periodRules: 45,
                zones: 0
            )

        case "pcm":
            Unicode.CLDR.Record(
                months: [231, 3, 232, 233, 3, 232],
                days: [235, 1, 235, 236, 235, 1, 235, 236],
                eras: [136, 137, 136],
                dates: 19,
                numbers: 1,
                skeletons: 97,
                intervals: 91,
                currency: 192,
                direction: .leftToRight,
                times: 25,
                joints: 55,
                clocks: 18,
                periods: 88,
                periodRules: 0,
                zones: 0
            )

        case "pl":
            Unicode.CLDR.Record(
                months: [234, 235, 236, 234, 237, 238],
                days: [237, 238, 239, 240, 237, 241, 239, 240],
                eras: [138, 139, 138],
                dates: 83,
                numbers: 8,
                skeletons: 98,
                intervals: 92,
                currency: 193,
                direction: .leftToRight,
                times: 0,
                joints: 54,
                clocks: 13,
                periods: 89,
                periodRules: 46,
                zones: 0
            )

        case "ps":
            Unicode.CLDR.Record(
                months: [239, 106, 239, 240, 241, 242],
                days: [242, 87, 87, 243, 242, 87, 87, 242],
                eras: [140, 141, 140],
                dates: 84,
                numbers: 32,
                skeletons: 99,
                intervals: 93,
                currency: 194,
                direction: .rightToLeft,
                times: 12,
                joints: 56,
                clocks: 66,
                periods: 90,
                periodRules: 0,
                zones: 0
            )

        case "ps-PK":
            Unicode.CLDR.Record(
                months: [239, 106, 239, 240, 241, 242],
                days: [242, 87, 87, 243, 242, 87, 87, 242],
                eras: [140, 141, 140],
                dates: 84,
                numbers: 32,
                skeletons: 99,
                intervals: 93,
                currency: 195,
                direction: .rightToLeft,
                times: 2,
                joints: 56,
                clocks: 66,
                periods: 90,
                periodRules: 0,
                zones: 0
            )

        case "pt":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [244, 245, 244, 246, 244, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 85,
                numbers: 7,
                skeletons: 100,
                intervals: 94,
                currency: 196,
                direction: .leftToRight,
                times: 0,
                joints: 57,
                clocks: 67,
                periods: 91,
                periodRules: 47,
                zones: 22
            )

        case "pt-AO":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 0,
                skeletons: 101,
                intervals: 95,
                currency: 197,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-CH", "pt-GQ", "pt-GW", "pt-PT", "pt-TL":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 198,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-CV":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 199,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-LU":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 200,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-MO":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 201,
                direction: .leftToRight,
                times: 1,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-MZ":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 202,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "pt-ST":
            Unicode.CLDR.Record(
                months: [243, 3, 244, 243, 3, 244],
                days: [247, 245, 244, 246, 247, 245, 244, 246],
                eras: [48, 142, 48],
                dates: 86,
                numbers: 8,
                skeletons: 101,
                intervals: 95,
                currency: 203,
                direction: .leftToRight,
                times: 0,
                joints: 58,
                clocks: 67,
                periods: 92,
                periodRules: 47,
                zones: 22
            )

        case "qu":
            Unicode.CLDR.Record(
                months: [245, 1, 96, 245, 1, 96],
                days: [248, 72, 248, 249, 248, 72, 248, 249],
                eras: [143, 144, 145],
                dates: 87,
                numbers: 1,
                skeletons: 102,
                intervals: 96,
                currency: 204,
                direction: .leftToRight,
                times: 1,
                joints: 59,
                clocks: 18,
                periods: 93,
                periodRules: 0,
                zones: 0
            )

        case "qu-BO":
            Unicode.CLDR.Record(
                months: [245, 1, 96, 245, 1, 96],
                days: [248, 72, 248, 249, 248, 72, 248, 249],
                eras: [143, 144, 145],
                dates: 87,
                numbers: 7,
                skeletons: 102,
                intervals: 96,
                currency: 205,
                direction: .leftToRight,
                times: 1,
                joints: 59,
                clocks: 18,
                periods: 93,
                periodRules: 0,
                zones: 0
            )

        case "qu-EC":
            Unicode.CLDR.Record(
                months: [245, 1, 96, 245, 1, 96],
                days: [248, 72, 248, 249, 248, 72, 248, 249],
                eras: [143, 144, 145],
                dates: 87,
                numbers: 1,
                skeletons: 102,
                intervals: 96,
                currency: 206,
                direction: .leftToRight,
                times: 1,
                joints: 59,
                clocks: 18,
                periods: 93,
                periodRules: 0,
                zones: 0
            )

        case "ro":
            Unicode.CLDR.Record(
                months: [246, 247, 248, 246, 247, 248],
                days: [250, 75, 251, 252, 250, 75, 251, 252],
                eras: [146, 147, 146],
                dates: 25,
                numbers: 7,
                skeletons: 103,
                intervals: 97,
                currency: 207,
                direction: .leftToRight,
                times: 0,
                joints: 60,
                clocks: 18,
                periods: 94,
                periodRules: 48,
                zones: 0
            )

        case "ro-MD":
            Unicode.CLDR.Record(
                months: [246, 247, 248, 246, 247, 248],
                days: [253, 254, 255, 252, 253, 254, 255, 252],
                eras: [146, 147, 146],
                dates: 25,
                numbers: 7,
                skeletons: 103,
                intervals: 97,
                currency: 208,
                direction: .leftToRight,
                times: 0,
                joints: 60,
                clocks: 18,
                periods: 95,
                periodRules: 48,
                zones: 0
            )

        case "ru":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 33,
                skeletons: 104,
                intervals: 98,
                currency: 209,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "ru-BY":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 33,
                skeletons: 104,
                intervals: 98,
                currency: 210,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "ru-KG":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 33,
                skeletons: 104,
                intervals: 98,
                currency: 211,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "ru-KZ":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 33,
                skeletons: 104,
                intervals: 98,
                currency: 212,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "ru-MD":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 33,
                skeletons: 104,
                intervals: 98,
                currency: 213,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "ru-UA":
            Unicode.CLDR.Record(
                months: [249, 188, 250, 251, 188, 189],
                days: [256, 257, 256, 258, 256, 257, 256, 258],
                eras: [148, 149, 150],
                dates: 88,
                numbers: 34,
                skeletons: 105,
                intervals: 99,
                currency: 209,
                direction: .leftToRight,
                times: 0,
                joints: 61,
                clocks: 68,
                periods: 96,
                periodRules: 49,
                zones: 0
            )

        case "sd", "sd-Arab":
            Unicode.CLDR.Record(
                months: [252, 3, 252, 252, 3, 252],
                days: [259, 260, 259, 259, 259, 260, 259, 259],
                eras: [151, 152, 151],
                dates: 89,
                numbers: 35,
                skeletons: 106,
                intervals: 100,
                currency: 214,
                direction: .rightToLeft,
                times: 2,
                joints: 0,
                clocks: 8,
                periods: 97,
                periodRules: 0,
                zones: 23
            )

        case "si":
            Unicode.CLDR.Record(
                months: [253, 254, 253, 253, 254, 253],
                days: [261, 262, 263, 264, 261, 262, 263, 264],
                eras: [153, 154, 153],
                dates: 90,
                numbers: 1,
                skeletons: 107,
                intervals: 101,
                currency: 215,
                direction: .leftToRight,
                times: 0,
                joints: 62,
                clocks: 69,
                periods: 98,
                periodRules: 50,
                zones: 24
            )

        case "sk":
            Unicode.CLDR.Record(
                months: [255, 46, 256, 255, 46, 257],
                days: [265, 266, 265, 267, 265, 266, 265, 267],
                eras: [155, 156, 155],
                dates: 91,
                numbers: 0,
                skeletons: 108,
                intervals: 102,
                currency: 216,
                direction: .leftToRight,
                times: 3,
                joints: 63,
                clocks: 70,
                periods: 99,
                periodRules: 10,
                zones: 0
            )

        case "sl":
            Unicode.CLDR.Record(
                months: [258, 46, 259, 258, 46, 259],
                days: [268, 269, 268, 270, 268, 269, 268, 270],
                eras: [113, 157, 113],
                dates: 92,
                numbers: 36,
                skeletons: 109,
                intervals: 103,
                currency: 217,
                direction: .leftToRight,
                times: 0,
                joints: 64,
                clocks: 71,
                periods: 100,
                periodRules: 51,
                zones: 25
            )

        case "so":
            Unicode.CLDR.Record(
                months: [260, 261, 262, 260, 261, 263],
                days: [271, 272, 271, 273, 271, 272, 271, 273],
                eras: [26, 158, 45],
                dates: 93,
                numbers: 37,
                skeletons: 110,
                intervals: 104,
                currency: 218,
                direction: .leftToRight,
                times: 1,
                joints: 65,
                clocks: 72,
                periods: 101,
                periodRules: 0,
                zones: 0
            )

        case "so-DJ":
            Unicode.CLDR.Record(
                months: [260, 261, 262, 260, 261, 263],
                days: [271, 272, 271, 273, 271, 272, 271, 273],
                eras: [26, 158, 45],
                dates: 93,
                numbers: 37,
                skeletons: 110,
                intervals: 104,
                currency: 219,
                direction: .leftToRight,
                times: 1,
                joints: 65,
                clocks: 72,
                periods: 101,
                periodRules: 0,
                zones: 0
            )

        case "so-ET":
            Unicode.CLDR.Record(
                months: [260, 261, 262, 260, 261, 263],
                days: [271, 272, 271, 273, 271, 272, 271, 273],
                eras: [26, 158, 45],
                dates: 93,
                numbers: 37,
                skeletons: 110,
                intervals: 104,
                currency: 220,
                direction: .leftToRight,
                times: 1,
                joints: 65,
                clocks: 72,
                periods: 101,
                periodRules: 0,
                zones: 0
            )

        case "so-KE":
            Unicode.CLDR.Record(
                months: [260, 261, 262, 260, 261, 263],
                days: [271, 272, 271, 273, 271, 272, 271, 273],
                eras: [26, 158, 45],
                dates: 93,
                numbers: 37,
                skeletons: 110,
                intervals: 104,
                currency: 221,
                direction: .leftToRight,
                times: 0,
                joints: 65,
                clocks: 72,
                periods: 101,
                periodRules: 0,
                zones: 0
            )

        case "sq":
            Unicode.CLDR.Record(
                months: [264, 265, 266, 264, 265, 266],
                days: [274, 275, 274, 276, 274, 275, 274, 276],
                eras: [159, 160, 159],
                dates: 94,
                numbers: 8,
                skeletons: 111,
                intervals: 105,
                currency: 222,
                direction: .leftToRight,
                times: 26,
                joints: 13,
                clocks: 73,
                periods: 102,
                periodRules: 52,
                zones: 26
            )

        case "sq-MK":
            Unicode.CLDR.Record(
                months: [264, 265, 266, 264, 265, 266],
                days: [274, 275, 274, 276, 274, 275, 274, 276],
                eras: [159, 160, 159],
                dates: 94,
                numbers: 8,
                skeletons: 111,
                intervals: 105,
                currency: 223,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 73,
                periods: 102,
                periodRules: 52,
                zones: 26
            )

        case "sq-XK":
            Unicode.CLDR.Record(
                months: [264, 265, 266, 264, 265, 266],
                days: [274, 275, 274, 276, 274, 275, 274, 276],
                eras: [159, 160, 159],
                dates: 94,
                numbers: 8,
                skeletons: 111,
                intervals: 105,
                currency: 222,
                direction: .leftToRight,
                times: 0,
                joints: 13,
                clocks: 73,
                periods: 102,
                periodRules: 52,
                zones: 26
            )

        case "sr", "sr-Cyrl":
            Unicode.CLDR.Record(
                months: [267, 201, 268, 267, 201, 268],
                days: [277, 278, 279, 280, 277, 278, 279, 280],
                eras: [161, 162, 163],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 106,
                currency: 224,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 103,
                periodRules: 32,
                zones: 0
            )

        case "sr-Cyrl-BA":
            Unicode.CLDR.Record(
                months: [267, 201, 268, 267, 201, 268],
                days: [281, 278, 279, 282, 281, 278, 279, 282],
                eras: [161, 164, 163],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 106,
                currency: 224,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 104,
                periodRules: 32,
                zones: 0
            )

        case "sr-Cyrl-ME":
            Unicode.CLDR.Record(
                months: [269, 201, 268, 269, 201, 268],
                days: [277, 278, 279, 283, 277, 278, 279, 283],
                eras: [161, 164, 163],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 106,
                currency: 224,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 105,
                periodRules: 32,
                zones: 0
            )

        case "sr-Cyrl-XK":
            Unicode.CLDR.Record(
                months: [269, 201, 268, 269, 201, 268],
                days: [277, 278, 279, 280, 277, 278, 279, 280],
                eras: [161, 162, 163],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 106,
                currency: 224,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 106,
                periodRules: 32,
                zones: 0
            )

        case "sr-Latn":
            Unicode.CLDR.Record(
                months: [270, 46, 271, 270, 46, 271],
                days: [284, 35, 285, 286, 284, 35, 285, 286],
                eras: [21, 165, 138],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 107,
                currency: 225,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 107,
                periodRules: 32,
                zones: 0
            )

        case "sr-Latn-BA":
            Unicode.CLDR.Record(
                months: [270, 46, 271, 270, 46, 271],
                days: [32, 35, 285, 34, 32, 35, 285, 34],
                eras: [21, 22, 138],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 107,
                currency: 225,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 108,
                periodRules: 32,
                zones: 0
            )

        case "sr-Latn-ME":
            Unicode.CLDR.Record(
                months: [272, 46, 271, 272, 46, 271],
                days: [284, 35, 285, 287, 284, 35, 285, 287],
                eras: [21, 22, 138],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 107,
                currency: 225,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 109,
                periodRules: 32,
                zones: 0
            )

        case "sr-Latn-XK":
            Unicode.CLDR.Record(
                months: [272, 46, 271, 272, 46, 271],
                days: [284, 35, 285, 286, 284, 35, 285, 286],
                eras: [21, 165, 138],
                dates: 95,
                numbers: 7,
                skeletons: 112,
                intervals: 107,
                currency: 225,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 74,
                periods: 110,
                periodRules: 32,
                zones: 0
            )

        case "sv":
            Unicode.CLDR.Record(
                months: [273, 3, 274, 273, 3, 274],
                days: [288, 54, 289, 290, 288, 54, 289, 290],
                eras: [36, 166, 36],
                dates: 48,
                numbers: 28,
                skeletons: 113,
                intervals: 108,
                currency: 226,
                direction: .leftToRight,
                times: 0,
                joints: 66,
                clocks: 18,
                periods: 111,
                periodRules: 12,
                zones: 19
            )

        case "sv-AX":
            Unicode.CLDR.Record(
                months: [273, 3, 274, 273, 3, 274],
                days: [288, 54, 289, 290, 288, 54, 289, 290],
                eras: [36, 166, 36],
                dates: 96,
                numbers: 28,
                skeletons: 114,
                intervals: 109,
                currency: 226,
                direction: .leftToRight,
                times: 0,
                joints: 66,
                clocks: 18,
                periods: 111,
                periodRules: 12,
                zones: 19
            )

        case "sv-FI":
            Unicode.CLDR.Record(
                months: [273, 3, 274, 273, 3, 274],
                days: [288, 54, 289, 290, 288, 54, 289, 290],
                eras: [36, 166, 36],
                dates: 97,
                numbers: 28,
                skeletons: 115,
                intervals: 110,
                currency: 226,
                direction: .leftToRight,
                times: 27,
                joints: 66,
                clocks: 75,
                periods: 112,
                periodRules: 12,
                zones: 19
            )

        case "sw":
            Unicode.CLDR.Record(
                months: [275, 3, 276, 275, 3, 276],
                days: [291, 1, 291, 291, 291, 1, 291, 291],
                eras: [167, 168, 167],
                dates: 19,
                numbers: 1,
                skeletons: 116,
                intervals: 111,
                currency: 227,
                direction: .leftToRight,
                times: 0,
                joints: 67,
                clocks: 18,
                periods: 113,
                periodRules: 53,
                zones: 4
            )

        case "sw-CD":
            Unicode.CLDR.Record(
                months: [275, 3, 276, 275, 3, 276],
                days: [291, 1, 291, 291, 291, 1, 291, 291],
                eras: [167, 168, 167],
                dates: 19,
                numbers: 7,
                skeletons: 116,
                intervals: 111,
                currency: 228,
                direction: .leftToRight,
                times: 0,
                joints: 67,
                clocks: 18,
                periods: 113,
                periodRules: 53,
                zones: 4
            )

        case "sw-KE":
            Unicode.CLDR.Record(
                months: [275, 3, 276, 275, 3, 276],
                days: [291, 1, 291, 291, 291, 1, 291, 291],
                eras: [167, 168, 167],
                dates: 19,
                numbers: 1,
                skeletons: 117,
                intervals: 111,
                currency: 229,
                direction: .leftToRight,
                times: 0,
                joints: 68,
                clocks: 18,
                periods: 113,
                periodRules: 53,
                zones: 4
            )

        case "sw-UG":
            Unicode.CLDR.Record(
                months: [275, 3, 276, 275, 3, 276],
                days: [291, 1, 291, 291, 291, 1, 291, 291],
                eras: [167, 168, 167],
                dates: 19,
                numbers: 1,
                skeletons: 116,
                intervals: 111,
                currency: 230,
                direction: .leftToRight,
                times: 0,
                joints: 67,
                clocks: 18,
                periods: 113,
                periodRules: 53,
                zones: 4
            )

        case "ta":
            Unicode.CLDR.Record(
                months: [277, 278, 279, 277, 278, 279],
                days: [292, 293, 293, 294, 292, 293, 293, 294],
                eras: [169, 170, 169],
                dates: 8,
                numbers: 9,
                skeletons: 118,
                intervals: 112,
                currency: 231,
                direction: .leftToRight,
                times: 2,
                joints: 69,
                clocks: 42,
                periods: 114,
                periodRules: 54,
                zones: 0
            )

        case "ta-LK":
            Unicode.CLDR.Record(
                months: [277, 278, 279, 277, 278, 279],
                days: [292, 293, 293, 294, 292, 293, 293, 294],
                eras: [169, 170, 169],
                dates: 8,
                numbers: 9,
                skeletons: 118,
                intervals: 112,
                currency: 232,
                direction: .leftToRight,
                times: 0,
                joints: 69,
                clocks: 42,
                periods: 114,
                periodRules: 54,
                zones: 0
            )

        case "ta-MY":
            Unicode.CLDR.Record(
                months: [277, 278, 279, 277, 278, 279],
                days: [292, 293, 293, 294, 292, 293, 293, 294],
                eras: [169, 170, 169],
                dates: 8,
                numbers: 1,
                skeletons: 118,
                intervals: 112,
                currency: 233,
                direction: .leftToRight,
                times: 2,
                joints: 69,
                clocks: 42,
                periods: 114,
                periodRules: 54,
                zones: 0
            )

        case "ta-SG":
            Unicode.CLDR.Record(
                months: [277, 278, 279, 277, 278, 279],
                days: [292, 293, 293, 294, 292, 293, 293, 294],
                eras: [169, 170, 169],
                dates: 8,
                numbers: 1,
                skeletons: 118,
                intervals: 112,
                currency: 234,
                direction: .leftToRight,
                times: 2,
                joints: 69,
                clocks: 42,
                periods: 114,
                periodRules: 54,
                zones: 0
            )

        case "te":
            Unicode.CLDR.Record(
                months: [280, 281, 282, 280, 281, 282],
                days: [295, 296, 297, 298, 295, 296, 297, 298],
                eras: [171, 172, 171],
                dates: 98,
                numbers: 9,
                skeletons: 119,
                intervals: 113,
                currency: 151,
                direction: .leftToRight,
                times: 2,
                joints: 70,
                clocks: 8,
                periods: 115,
                periodRules: 33,
                zones: 0
            )

        case "th":
            Unicode.CLDR.Record(
                months: [283, 283, 284, 283, 283, 284],
                days: [299, 300, 301, 302, 299, 300, 301, 302],
                eras: [173, 174, 173],
                dates: 99,
                numbers: 1,
                skeletons: 120,
                intervals: 114,
                currency: 235,
                direction: .leftToRight,
                times: 28,
                joints: 71,
                clocks: 76,
                periods: 116,
                periodRules: 55,
                zones: 0
            )

        case "tk":
            Unicode.CLDR.Record(
                months: [285, 286, 287, 288, 286, 289],
                days: [303, 304, 305, 306, 307, 304, 308, 309],
                eras: [175, 176, 175],
                dates: 100,
                numbers: 38,
                skeletons: 121,
                intervals: 115,
                currency: 236,
                direction: .leftToRight,
                times: 0,
                joints: 72,
                clocks: 77,
                periods: 117,
                periodRules: 0,
                zones: 0
            )

        case "tr":
            Unicode.CLDR.Record(
                months: [290, 291, 292, 290, 291, 292],
                days: [310, 311, 312, 313, 310, 311, 312, 313],
                eras: [177, 178, 177],
                dates: 101,
                numbers: 7,
                skeletons: 122,
                intervals: 116,
                currency: 237,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 78,
                periods: 118,
                periodRules: 56,
                zones: 0
            )

        case "tr-CY":
            Unicode.CLDR.Record(
                months: [290, 291, 292, 290, 291, 292],
                days: [310, 311, 312, 313, 310, 311, 312, 313],
                eras: [177, 178, 177],
                dates: 101,
                numbers: 7,
                skeletons: 122,
                intervals: 116,
                currency: 237,
                direction: .leftToRight,
                times: 1,
                joints: 0,
                clocks: 78,
                periods: 118,
                periodRules: 56,
                zones: 0
            )

        case "uk":
            Unicode.CLDR.Record(
                months: [293, 294, 295, 293, 296, 297],
                days: [24, 314, 24, 315, 24, 314, 24, 315],
                eras: [179, 180, 181],
                dates: 102,
                numbers: 0,
                skeletons: 123,
                intervals: 117,
                currency: 238,
                direction: .leftToRight,
                times: 0,
                joints: 73,
                clocks: 18,
                periods: 119,
                periodRules: 23,
                zones: 0
            )

        case "ur":
            Unicode.CLDR.Record(
                months: [298, 106, 298, 298, 299, 298],
                days: [316, 317, 316, 316, 316, 317, 316, 316],
                eras: [182, 182, 182],
                dates: 103,
                numbers: 20,
                skeletons: 125,
                intervals: 119,
                currency: 239,
                direction: .rightToLeft,
                times: 2,
                joints: 74,
                clocks: 0,
                periods: 120,
                periodRules: 57,
                zones: 4
            )

        case "ur-IN":
            Unicode.CLDR.Record(
                months: [298, 106, 298, 298, 299, 298],
                days: [316, 317, 316, 316, 316, 317, 316, 316],
                eras: [182, 182, 182],
                dates: 103,
                numbers: 32,
                skeletons: 125,
                intervals: 119,
                currency: 167,
                direction: .rightToLeft,
                times: 2,
                joints: 74,
                clocks: 0,
                periods: 120,
                periodRules: 57,
                zones: 0
            )

        case "uz", "uz-Latn":
            Unicode.CLDR.Record(
                months: [300, 301, 302, 303, 301, 304],
                days: [318, 319, 320, 321, 318, 319, 320, 321],
                eras: [183, 184, 183],
                dates: 104,
                numbers: 39,
                skeletons: 126,
                intervals: 120,
                currency: 240,
                direction: .leftToRight,
                times: 29,
                joints: 13,
                clocks: 79,
                periods: 121,
                periodRules: 58,
                zones: 0
            )

        case "vi":
            Unicode.CLDR.Record(
                months: [305, 1, 306, 307, 1, 307],
                days: [322, 323, 323, 324, 322, 323, 323, 324],
                eras: [185, 186, 187],
                dates: 8,
                numbers: 7,
                skeletons: 127,
                intervals: 121,
                currency: 241,
                direction: .leftToRight,
                times: 0,
                joints: 75,
                clocks: 80,
                periods: 122,
                periodRules: 7,
                zones: 0
            )

        case "yo":
            Unicode.CLDR.Record(
                months: [308, 309, 308, 308, 309, 308],
                days: [325, 326, 325, 327, 325, 326, 325, 325],
                eras: [188, 189, 188],
                dates: 105,
                numbers: 1,
                skeletons: 128,
                intervals: 122,
                currency: 242,
                direction: .leftToRight,
                times: 30,
                joints: 76,
                clocks: 18,
                periods: 123,
                periodRules: 0,
                zones: 27
            )

        case "yo-BJ":
            Unicode.CLDR.Record(
                months: [310, 311, 310, 310, 311, 310],
                days: [328, 329, 328, 330, 328, 329, 328, 328],
                eras: [188, 190, 188],
                dates: 105,
                numbers: 1,
                skeletons: 128,
                intervals: 122,
                currency: 242,
                direction: .leftToRight,
                times: 30,
                joints: 76,
                clocks: 18,
                periods: 124,
                periodRules: 0,
                zones: 27
            )

        case "yue", "yue-Hant", "yue-Hant-MO":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [331, 332, 332, 331, 331, 332, 332, 331],
                eras: [191, 191, 191],
                dates: 106,
                numbers: 40,
                skeletons: 129,
                intervals: 123,
                currency: 243,
                direction: .leftToRight,
                times: 31,
                joints: 77,
                clocks: 81,
                periods: 125,
                periodRules: 59,
                zones: 7
            )

        case "yue-Hans":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [331, 332, 332, 331, 331, 332, 332, 331],
                eras: [191, 191, 191],
                dates: 106,
                numbers: 41,
                skeletons: 129,
                intervals: 123,
                currency: 243,
                direction: .leftToRight,
                times: 32,
                joints: 0,
                clocks: 82,
                periods: 126,
                periodRules: 59,
                zones: 0
            )

        case "yue-Hant-CN":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [331, 332, 332, 331, 331, 332, 332, 331],
                eras: [191, 191, 191],
                dates: 106,
                numbers: 40,
                skeletons: 129,
                intervals: 123,
                currency: 243,
                direction: .leftToRight,
                times: 32,
                joints: 77,
                clocks: 81,
                periods: 127,
                periodRules: 59,
                zones: 7
            )

        case "zh", "zh-Hans":
            Unicode.CLDR.Record(
                months: [167, 1, 312, 167, 1, 312],
                days: [333, 332, 333, 331, 333, 332, 333, 331],
                eras: [192, 192, 192],
                dates: 107,
                numbers: 1,
                skeletons: 130,
                intervals: 124,
                currency: 244,
                direction: .leftToRight,
                times: 21,
                joints: 0,
                clocks: 83,
                periods: 128,
                periodRules: 59,
                zones: 21
            )

        case "zh-Hans-HK":
            Unicode.CLDR.Record(
                months: [167, 1, 312, 167, 1, 312],
                days: [333, 332, 333, 331, 333, 332, 333, 331],
                eras: [192, 192, 192],
                dates: 108,
                numbers: 1,
                skeletons: 131,
                intervals: 125,
                currency: 245,
                direction: .leftToRight,
                times: 33,
                joints: 0,
                clocks: 84,
                periods: 128,
                periodRules: 59,
                zones: 21
            )

        case "zh-Hans-MO":
            Unicode.CLDR.Record(
                months: [167, 1, 312, 167, 1, 312],
                days: [333, 332, 333, 331, 333, 332, 333, 331],
                eras: [192, 192, 192],
                dates: 108,
                numbers: 1,
                skeletons: 132,
                intervals: 126,
                currency: 246,
                direction: .leftToRight,
                times: 33,
                joints: 0,
                clocks: 83,
                periods: 128,
                periodRules: 59,
                zones: 21
            )

        case "zh-Hans-MY":
            Unicode.CLDR.Record(
                months: [167, 1, 312, 167, 1, 312],
                days: [333, 332, 333, 331, 333, 332, 333, 331],
                eras: [192, 192, 192],
                dates: 107,
                numbers: 1,
                skeletons: 130,
                intervals: 124,
                currency: 244,
                direction: .leftToRight,
                times: 33,
                joints: 0,
                clocks: 83,
                periods: 128,
                periodRules: 59,
                zones: 21
            )

        case "zh-Hans-SG":
            Unicode.CLDR.Record(
                months: [167, 1, 312, 167, 1, 312],
                days: [333, 332, 333, 331, 333, 332, 333, 331],
                eras: [192, 192, 192],
                dates: 109,
                numbers: 1,
                skeletons: 133,
                intervals: 127,
                currency: 247,
                direction: .leftToRight,
                times: 33,
                joints: 0,
                clocks: 83,
                periods: 128,
                periodRules: 59,
                zones: 21
            )

        case "zh-Hant":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [334, 332, 332, 331, 334, 332, 332, 331],
                eras: [191, 191, 191],
                dates: 106,
                numbers: 40,
                skeletons: 134,
                intervals: 128,
                currency: 248,
                direction: .leftToRight,
                times: 34,
                joints: 77,
                clocks: 85,
                periods: 129,
                periodRules: 59,
                zones: 0
            )

        case "zh-Hant-HK":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [334, 332, 332, 331, 334, 332, 332, 331],
                eras: [192, 192, 192],
                dates: 110,
                numbers: 40,
                skeletons: 135,
                intervals: 129,
                currency: 249,
                direction: .leftToRight,
                times: 31,
                joints: 77,
                clocks: 86,
                periods: 130,
                periodRules: 59,
                zones: 0
            )

        case "zh-Hant-MO":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [334, 332, 332, 331, 334, 332, 332, 331],
                eras: [192, 192, 192],
                dates: 110,
                numbers: 40,
                skeletons: 135,
                intervals: 129,
                currency: 250,
                direction: .leftToRight,
                times: 31,
                joints: 77,
                clocks: 86,
                periods: 130,
                periodRules: 59,
                zones: 0
            )

        case "zh-Hant-MY":
            Unicode.CLDR.Record(
                months: [167, 1, 167, 167, 1, 167],
                days: [334, 332, 332, 331, 334, 332, 332, 331],
                eras: [191, 191, 191],
                dates: 106,
                numbers: 40,
                skeletons: 134,
                intervals: 128,
                currency: 248,
                direction: .leftToRight,
                times: 33,
                joints: 77,
                clocks: 85,
                periods: 129,
                periodRules: 59,
                zones: 0
            )

        case "zu":
            Unicode.CLDR.Record(
                months: [313, 314, 315, 313, 3, 315],
                days: [335, 336, 335, 337, 335, 336, 335, 337],
                eras: [26, 26, 26],
                dates: 24,
                numbers: 1,
                skeletons: 136,
                intervals: 130,
                currency: 251,
                direction: .leftToRight,
                times: 0,
                joints: 0,
                clocks: 18,
                periods: 131,
                periodRules: 60,
                zones: 0
            )

        default: nil
        }
    }

    static let identifiers: [String] = [
        "af",
        "af-NA",
        "ak",
        "am",
        "ar",
        "ar-AE",
        "ar-BH",
        "ar-DJ",
        "ar-DZ",
        "ar-EG",
        "ar-EH",
        "ar-ER",
        "ar-IL",
        "ar-IQ",
        "ar-JO",
        "ar-KM",
        "ar-KW",
        "ar-LB",
        "ar-LY",
        "ar-MA",
        "ar-MR",
        "ar-OM",
        "ar-PS",
        "ar-QA",
        "ar-SA",
        "ar-SD",
        "ar-SO",
        "ar-SS",
        "ar-SY",
        "ar-TD",
        "ar-TN",
        "ar-YE",
        "as",
        "az",
        "az-Latn",
        "be",
        "be-tarask",
        "bg",
        "bn",
        "bn-IN",
        "bs",
        "bs-Latn",
        "ca",
        "ca-AD",
        "ca-ES-valencia",
        "ca-FR",
        "ca-IT",
        "chr",
        "cs",
        "cv",
        "cy",
        "da",
        "da-GL",
        "de",
        "de-AT",
        "de-BE",
        "de-CH",
        "de-IT",
        "de-LI",
        "de-LU",
        "dsb",
        "el",
        "el-CY",
        "el-polyton",
        "en",
        "en-001",
        "en-150",
        "en-AE",
        "en-AG",
        "en-AI",
        "en-AS",
        "en-AT",
        "en-AU",
        "en-BB",
        "en-BE",
        "en-BI",
        "en-BM",
        "en-BS",
        "en-BW",
        "en-BZ",
        "en-CA",
        "en-CC",
        "en-CH",
        "en-CK",
        "en-CM",
        "en-CX",
        "en-CY",
        "en-CZ",
        "en-DE",
        "en-DG",
        "en-DK",
        "en-DM",
        "en-EE",
        "en-ER",
        "en-ES",
        "en-FI",
        "en-FJ",
        "en-FK",
        "en-FM",
        "en-FR",
        "en-GB",
        "en-GD",
        "en-GE",
        "en-GG",
        "en-GH",
        "en-GI",
        "en-GM",
        "en-GS",
        "en-GU",
        "en-GY",
        "en-HK",
        "en-HU",
        "en-ID",
        "en-IE",
        "en-IL",
        "en-IM",
        "en-IN",
        "en-IO",
        "en-IT",
        "en-JE",
        "en-JM",
        "en-JP",
        "en-KE",
        "en-KI",
        "en-KN",
        "en-KY",
        "en-LC",
        "en-LR",
        "en-LS",
        "en-LT",
        "en-LV",
        "en-MG",
        "en-MH",
        "en-MO",
        "en-MP",
        "en-MS",
        "en-MT",
        "en-MU",
        "en-MV",
        "en-MW",
        "en-MY",
        "en-NA",
        "en-NF",
        "en-NG",
        "en-NL",
        "en-NO",
        "en-NR",
        "en-NU",
        "en-NZ",
        "en-PG",
        "en-PH",
        "en-PK",
        "en-PL",
        "en-PN",
        "en-PR",
        "en-PT",
        "en-PW",
        "en-RO",
        "en-RW",
        "en-SB",
        "en-SC",
        "en-SD",
        "en-SE",
        "en-SG",
        "en-SH",
        "en-SI",
        "en-SK",
        "en-SL",
        "en-SS",
        "en-SX",
        "en-SZ",
        "en-TC",
        "en-TK",
        "en-TO",
        "en-TT",
        "en-TV",
        "en-TZ",
        "en-UA",
        "en-UG",
        "en-UM",
        "en-VC",
        "en-VG",
        "en-VI",
        "en-VU",
        "en-WS",
        "en-ZA",
        "en-ZM",
        "en-ZW",
        "es",
        "es-419",
        "es-AR",
        "es-BO",
        "es-BR",
        "es-BZ",
        "es-CL",
        "es-CO",
        "es-CR",
        "es-CU",
        "es-DO",
        "es-EA",
        "es-EC",
        "es-GQ",
        "es-GT",
        "es-HN",
        "es-IC",
        "es-MX",
        "es-NI",
        "es-PA",
        "es-PE",
        "es-PH",
        "es-PR",
        "es-PY",
        "es-SV",
        "es-US",
        "es-UY",
        "es-VE",
        "et",
        "eu",
        "fa",
        "fa-AF",
        "fi",
        "fil",
        "fr",
        "fr-BE",
        "fr-BF",
        "fr-BI",
        "fr-BJ",
        "fr-BL",
        "fr-CA",
        "fr-CD",
        "fr-CF",
        "fr-CG",
        "fr-CH",
        "fr-CI",
        "fr-CM",
        "fr-DJ",
        "fr-DZ",
        "fr-GA",
        "fr-GF",
        "fr-GN",
        "fr-GP",
        "fr-GQ",
        "fr-HT",
        "fr-KM",
        "fr-LU",
        "fr-MA",
        "fr-MC",
        "fr-MF",
        "fr-MG",
        "fr-ML",
        "fr-MQ",
        "fr-MR",
        "fr-MU",
        "fr-NC",
        "fr-NE",
        "fr-PF",
        "fr-PM",
        "fr-RE",
        "fr-RW",
        "fr-SC",
        "fr-SN",
        "fr-SY",
        "fr-TD",
        "fr-TG",
        "fr-TN",
        "fr-VU",
        "fr-WF",
        "fr-YT",
        "ga",
        "ga-GB",
        "gd",
        "gl",
        "gu",
        "ha",
        "ha-GH",
        "ha-NE",
        "he",
        "hi",
        "hi-Latn",
        "hr",
        "hr-BA",
        "hsb",
        "hu",
        "hy",
        "id",
        "ig",
        "is",
        "it",
        "it-CH",
        "it-SM",
        "it-VA",
        "ja",
        "jv",
        "ka",
        "kk",
        "kk-Arab",
        "kk-Cyrl",
        "kk-KZ",
        "km",
        "kn",
        "ko",
        "ko-CN",
        "ko-KP",
        "kok",
        "kok-Deva",
        "ky",
        "lo",
        "lt",
        "lv",
        "mk",
        "ml",
        "mn",
        "mr",
        "ms",
        "ms-BN",
        "ms-ID",
        "ms-SG",
        "my",
        "ne",
        "ne-IN",
        "nl",
        "nl-AW",
        "nl-BE",
        "nl-BQ",
        "nl-CW",
        "nl-SR",
        "nl-SX",
        "nn",
        "no",
        "or",
        "pa",
        "pa-Guru",
        "pcm",
        "pl",
        "ps",
        "ps-PK",
        "pt",
        "pt-AO",
        "pt-CH",
        "pt-CV",
        "pt-GQ",
        "pt-GW",
        "pt-LU",
        "pt-MO",
        "pt-MZ",
        "pt-PT",
        "pt-ST",
        "pt-TL",
        "qu",
        "qu-BO",
        "qu-EC",
        "ro",
        "ro-MD",
        "ru",
        "ru-BY",
        "ru-KG",
        "ru-KZ",
        "ru-MD",
        "ru-UA",
        "sd",
        "sd-Arab",
        "si",
        "sk",
        "sl",
        "so",
        "so-DJ",
        "so-ET",
        "so-KE",
        "sq",
        "sq-MK",
        "sq-XK",
        "sr",
        "sr-Cyrl",
        "sr-Cyrl-BA",
        "sr-Cyrl-ME",
        "sr-Cyrl-XK",
        "sr-Latn",
        "sr-Latn-BA",
        "sr-Latn-ME",
        "sr-Latn-XK",
        "sv",
        "sv-AX",
        "sv-FI",
        "sw",
        "sw-CD",
        "sw-KE",
        "sw-UG",
        "ta",
        "ta-LK",
        "ta-MY",
        "ta-SG",
        "te",
        "th",
        "tk",
        "tr",
        "tr-CY",
        "uk",
        "und",
        "ur",
        "ur-IN",
        "uz",
        "uz-Latn",
        "vi",
        "yo",
        "yo-BJ",
        "yue",
        "yue-Hans",
        "yue-Hant",
        "yue-Hant-CN",
        "yue-Hant-MO",
        "zh",
        "zh-Hans",
        "zh-Hans-HK",
        "zh-Hans-MO",
        "zh-Hans-MY",
        "zh-Hans-SG",
        "zh-Hant",
        "zh-Hant-HK",
        "zh-Hant-MO",
        "zh-Hant-MY",
        "zu",
    ]
}
