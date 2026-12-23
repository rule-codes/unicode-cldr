extension Unicode.CLDR.Time.Cycle {

    static func preferred(_ key: String) -> Unicode.CLDR.Time.Cycle? {
        switch key {
        case "419", "AE", "AG", "AL", "AS", "AU", "BB", "BD", "BH", "BM", "BN", "BO", "BS", "BT", "CA", "CO",
            "CR", "CU", "CY", "DJ", "DM", "DO", "DZ", "EC", "EG", "EH", "ER", "ET", "FJ", "FM", "GD", "GH",
            "GM", "GR", "GT", "GU", "GY", "HK", "HN", "IN", "IQ", "JM", "JO", "KH", "KI", "KN", "KP", "KR",
            "KW", "KY", "LB", "LC", "LR", "LS", "LY", "MH", "MO", "MP", "MR", "MW", "MX", "MY", "NA", "NI",
            "NZ", "OM", "PA", "PE", "PG", "PH", "PK", "PR", "PS", "PW", "QA", "SA", "SB", "SD", "SG", "SL",
            "SO", "SS", "SV", "SY", "SZ", "TC", "TD", "TN", "TO", "TT", "TW", "UM", "US", "VC", "VE", "VG",
            "VI", "VU", "WS", "YE", "ak", "am", "ar", "ar-001", "as", "bn", "chr", "el", "en", "en-001",
            "en-HK", "en-MY", "fil", "gu", "gu-IN", "hi", "hi-IN", "km", "kn", "kn-IN", "ko", "kok", "ml",
            "ml-IN", "mr", "mr-IN", "ms", "or", "pa", "pa-Arab", "pa-IN", "qu", "sd", "sd-Deva", "sd-Khoj",
            "sd-Sind", "so", "sq", "ta", "ta-IN", "te", "te-IN", "ur", "yue", "zh-Bopo", "zh-Hanb",
            "zh-Hant":
            .h12

        case "af-ZA", "az-Arab", "ca-ES", "en-IL", "en-Shaw", "es-BR", "es-ES", "es-GQ", "fr-CA", "gl-ES",
            "it-CH", "it-IT", "kk-Arab", "ku-SY", "ky-Arab", "ky-Latn", "mn-Mong", "uz-Arab", "yue-Hans",
            "zu-ZA":
            .h23

        default: nil
        }
    }
}
