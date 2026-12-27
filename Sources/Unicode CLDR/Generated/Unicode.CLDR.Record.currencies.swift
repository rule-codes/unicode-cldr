import Cardinal

extension Unicode.CLDR.Record {

    static let currencies: [Unicode.CLDR.Currency.Data] = [
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nNZD=NZ$\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nZAR=R"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nNAD=$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nZAR=R"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGHS=GH₵\nHKD=HK$\nILS=₪\nINR=₹\nIQD=Irak dinaa\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=AAS\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nETB=ብር\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤;\u{200F}-#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}"), .minusSign], suffix: [.text("\u{A0}"), .currency]),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDJF=Fdj\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nERN=Nfk\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKMF=CF\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=UK£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSOS=S\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AED=د.إ.\u{200F}\nAUD=AU$\nBHD=د.ب.\u{200F}\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDZD=د.ج.\u{200F}\nEGP=ج.م.\u{200F}\nEUR=€\nGBP=GB£\nHKD=HK$\nILS=₪\nINR=₹\nIQD=د.ع.\u{200F}\nIRR=ر.إ.\nJOD=د.أ.\u{200F}\nJPY=JP¥\nKRW=₩\nKWD=د.ك.\u{200F}\nLBP=ل.ل.\u{200F}\nLYD=د.ل.\u{200F}\nMAD=د.م.\u{200F}\nMRU=أ.م.\nMXN=MX$\nNZD=NZ$\nOMR=ر.ع.\u{200F}\nQAR=ر.ق.\u{200F}\nSAR=ر.س.\u{200F}\nSDD=د.س.\u{200F}\nSDG=ج.س.\nSSP=£\nSYP=ل.س.\u{200F}\nTHB=฿\nTND=د.ت.\u{200F}\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nYER=ر.ي.\u{200F}"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nAZN=₼\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nBYN=Br\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nRUB=₽\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BGN=лв.\nEUR=€\nUSD=щ.д.\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##,##0.00¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBDT=৳\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBDT=৳\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BAM=KM\nEUR=€\nHRK=kn\nINR=₹\nJPY=¥\nKRW=₩\nRSD=din.\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=AU$\nESP=₧\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nNZD=NZ$\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=AU$\nESP=₧\nEUR=€\nFRF=F\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nNZD=NZ$\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nCSK=Kčs\nCZK=Kč\nEUR=€\nGBP=£\nHKD=HK$\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXEU=ECU\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nRUB=₽\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCNY=CN¥\nDKK=kr.\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ATS=öS\nAUD=AU$\nBGM=BGK\nBGO=BGJ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDEM=DM\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ATS=öS\nAUD=AU$\nBGM=BGK\nBGO=BGJ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDEM=DM\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ATS=öS\nAUD=AU$\nBGM=BGK\nBGO=BGJ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDEM=DM\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ATS=öS\nAUD=AU$\nBGM=BGK\nBGO=BGJ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDEM=DM\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ATS=öS\nAUD=AU$\nBGM=BGK\nBGO=BGJ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDEM=DM\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nLUF=F\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "BRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nPLN=zł\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGRD=Δρχ\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=$\nSCR=Rs\nXCG=Cg.\nXPF=CFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBIF=FBu\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBMD=$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nBSD=$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nBWP=P\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nBZD=$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDKK=kr.\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nERN=Nfk\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nFJD=$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nFKP=£\nGBP=GB£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGEL=₾\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGHS=GH₵\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=GB£\nGIP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGMD=D\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGYD=$\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nIDR=Rp\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJMD=$\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nKYD=$\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nLRD=$\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nZAR=R"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMGA=Ar\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMOP=MOP$\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=GB£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMUR=Rs\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMVR=Rf\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMWK=MK\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nMYR=RM\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNAD=$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNOK=kr\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPGK=K\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nPKR=Rs\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nRWF=RF\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSBD=$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSCR=SR\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSEK=kr\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSGD=$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=GB£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSHP=£\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSLE=Le\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=GB£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSSP=£\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ANG=NAf.\nAUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSZL=E\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTOP=T$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTTD=$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nTZS=TSh\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUGX=USh\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nVUV=VT\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nWST=WS$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nZMW=K"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nEUR=€\nTHB=฿\nUSD=US$\nVND=₫\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ARS=$\nESP=₧\nUSD=US$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BOB=Bs\nESP=₧\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BRL=R$\nESP=₧\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BZD=$\nESP=₧\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CLP=$\nESP=₧\nUSD=US$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "COP=$\nESP=₧\nUSD=US$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CRC=₡\nESP=₧\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CUP=$\nESP=₧\nUSD=US$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "DOP=RD$\nESP=₧\nUSD=US$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nUSD=$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nEUR=€\nTHB=฿\nUSD=US$\nVND=₫\nXAF=FCFA\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nGTQ=Q\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nHNL=L\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nMRO=MRU\nMRU=UM\nMXN=$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nNIO=C$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nPAB=B/.\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nPEN=S/\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nEUR=€\nPHP=₱\nTHB=฿\nUSD=US$\nVND=₫\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nUSD=$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nPYG=Gs.\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nJPY=¥\nUSD=$\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nUSD=US$\nUYU=$\nUYW=UP\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "ESP=₧\nVEF=Bs.\nVES=Bs.S\nXCG=Cg.\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEEK=kr\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nESP=₧\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200E}¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200E}"), .currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AFN=؋\nAUD=A$\nBRL=R$\nCAD=$CA\nCNY=¥CN\nEUR=€\nGBP=£\nHKD=$HK\nILS=₪\nINR=₹\nIRR=ریال\nJPY=¥\nKRW=₩\nMXN=$MX\nNZD=$NZ\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=$EC\nXOF=فرانک\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AFN=؋\nAUD=A$\nBRL=R$\nCAD=$CA\nCNY=¥CN\nEUR=€\nGBP=£\nHKD=$HK\nILS=₪\nINR=₹\nIRR=ریال\nJPY=¥\nKRW=₩\nMXN=$MX\nNZD=$NZ\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=$EC\nXOF=فرانک\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nFIM=mk\nGBP=£\nJPY=¥\nUSD=$\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBIF=FBu\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=$\u{A0}AU\nBEF=FB\nBRL=R$\nCAD=$\nCNY=CN¥\nCYP=£CY\nEUR=€\nFRF=F\nGBP=£\nHKD=$\u{A0}HK\nIEP=£IE\nILP=£IL\nITL=₤IT\nJPY=¥\nMTP=£MT\nNZD=$\u{A0}NZ\nRHD=$RH\nSGD=$\u{A0}SG\nUSD=$\u{A0}US\nXCG=Cg.\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCDF=FC\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nDJF=Fdj\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nDZD=DA\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nGNF=FG\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nHTG=G\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKMF=CF\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nLUF=F\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMGA=Ar\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMRU=UM\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMUR=Rs\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nRWF=RF\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSCR=SR\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nSYP=LS\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTND=DT\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ARS=$AR\nAUD=$AU\nBEF=FB\nBMD=$BM\nBND=$BN\nBRL=R$\nBZD=$BZ\nCAD=$CA\nCLP=$CL\nCOP=$CO\nCYP=£CY\nEUR=€\nFJD=$FJ\nFKP=£FK\nFRF=F\nGBP=£GB\nGIP=£GI\nIEP=£IE\nILP=£IL\nILS=₪\nINR=₹\nITL=₤IT\nKRW=₩\nLBP=£LB\nMTP=£MT\nMXN=$MX\nNAD=$NA\nNZD=$NZ\nRHD=$RH\nSBD=$SB\nSGD=$SG\nSRD=$SR\nTTD=$TT\nUSD=$US\nUYU=$UY\nVND=₫\nVUV=VT\nWST=$WS\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=FCFP\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nESP=₧\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=$MX\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCG=ƒ\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nGHS=GH₵\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "\u{200F}#,##0.00\u{A0}\u{200F}¤;\u{200F}-#,##0.00\u{A0}\u{200F}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}")], suffix: [.text("\u{A0}\u{200F}"), .currency]),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.text("\u{200F}"), .minusSign], suffix: [.text("\u{A0}\u{200F}"), .currency]),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=\u{200E}CN¥\u{200E}\nEUR=€\nGBP=£\nHKD=HK$\nILP=ל״י\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nHRK=kn\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BAM=KM\nEUR=€\nHRK=kn\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "HUF=Ft\nJPY=¥\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AMD=֏\nAUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nIDR=Rp\nILS=₪\nINR=Rs\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CNY=CN¥\nHKD=HK$\nILS=₪\nISK=kr.\nJPY=JP¥\nXAF=FCFA\nXCD=EC$\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nILS=₪\nNZD=NZ$\nPHP=₱\nTHB=฿\nXAF=FCFA\nXCD=EC$\nXCG=Cf\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nILS=₪\nNZD=NZ$\nPHP=₱\nTHB=฿\nXAF=FCFA\nXCD=EC$\nXCG=Cf\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=元\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=￥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nIDR=Rp\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BRL=R$\nCAD=CA$\nEUR=€\nGBP=£\nGEL=₾\nMXN=MX$\nTWD=NT$\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nKZT=₸\nLSL=ЛСЛ\nMXN=MX$\nNZD=NZ$\nRUB=₽\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nKZT=₸\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKHR=៛\nKRW=₩\nLSL=ឡូទី\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nRON=रॉन\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CNY=CN¥\nEUR=€\nJPY=JP¥\nKGS=сом\nTHB=฿\nVND=₫\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00;¤-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nLAK=₭\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nXCG=Cg.\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nLVL=Ls\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BRL=R$\nCAD=CA$\nEUR=€\nMKD=ден.\nMXN=MX$\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMNT=₮\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMYR=RM\nNZD=NZ$\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBND=$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMYR=RM\nNZD=NZ$\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nIDR=Rp\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMYR=RM\nNZD=NZ$\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMYR=RM\nNZD=NZ$\nSGD=$\nTWD=NT$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ANG=NAf\nAUD=A$\nAWG=Afl\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nHTG=G\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMMK=K\nMXN=MX$\nNZD=NZ$\nPAB=B/.\nPHP=₱\nTHB=฿\nTTD=TT$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNPR=नेरू\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=C$\nCNY=CN¥\nEUR=€\nFJD=FJ$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSBD=SI$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nZWG=ZiG"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nAWG=Afl.\nBRL=R$\nCAD=C$\nCNY=CN¥\nEUR=€\nFJD=FJ$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSBD=SI$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nZWG=ZiG"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=C$\nCNY=CN¥\nEUR=€\nFJD=FJ$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSBD=SI$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nZWG=ZiG"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ANG=NAf.\nAUD=AU$\nBRL=R$\nCAD=C$\nCNY=CN¥\nEUR=€\nFJD=FJ$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSBD=SI$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nZWG=ZiG"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00;¤\u{A0}-#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}"), .minusSign], suffix: []),
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=C$\nCNY=CN¥\nEUR=€\nFJD=FJ$\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSBD=SI$\nSRD=$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nZWG=ZiG"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nNOK=kr\nXCG=Cg.\nXOF=F\u{202F}CFA"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nGBP=£\nNOK=kr\nXCG=Cg.\nXOF=F\u{202F}CFA"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 2)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=KA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BRL=R$\nEUR=€\nPLN=zł\nXAF=FCFA\nXCD=EC$\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AFN=؋\nAUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AFN=؋\nAUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nPKR=Rs\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPTE=Esc.\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AOA=Kz\nAUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPTE=\u{200B}\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPTE=\u{200B}\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nCVE=\u{200B}\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nLUF=F\nMXN=MX$\nNZD=NZ$\nPTE=\u{200B}\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMOP=MOP$\nMXN=MX$\nNZD=NZ$\nPTE=\u{200B}\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nMZN=MTn\nNZD=NZ$\nPTE=\u{200B}\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPTE=\u{200B}\nSTN=Db\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=BBG\nBMD=DBM\nBRL=R$\nBZD=DBZ\nCAD=$CA\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPEN=S/\nTWD=NT$\nUSD=$US\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=BBG\nBMD=DBM\nBOB=Bs\nBRL=R$\nBZD=DBZ\nCAD=$CA\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=$US\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=BBG\nBMD=DBM\nBRL=R$\nBZD=DBZ\nCAD=$CA\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "XAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "MDL=L\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nRUB=₽\nRUR=р.\nTHB=฿\nTMT=ТМТ\nTWD=NT$\nUAH=₴\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=XXXX"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nBYN=Br\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nRUB=₽\nTHB=฿\nTMT=ТМТ\nTWD=NT$\nUAH=₴\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=XXXX"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKGS=сом\nKRW=₩\nMXN=MX$\nNZD=NZ$\nRUB=₽\nRUR=р.\nTHB=฿\nTMT=ТМТ\nTWD=NT$\nUAH=₴\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=XXXX"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nKZT=₸\nMXN=MX$\nNZD=NZ$\nRUB=₽\nRUR=р.\nTHB=฿\nTMT=ТМТ\nTWD=NT$\nUAH=₴\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=XXXX"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMDL=L\nMXN=MX$\nNZD=NZ$\nRUB=₽\nRUR=р.\nTHB=฿\nTMT=ТМТ\nTWD=NT$\nUAH=₴\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=XXXX"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPKR=Rs\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nLKR=රු.\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=සිෆ්එ\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "EUR=€\nILS=NIS\nMXN=MX$\nXAF=FCFA\nXCD=EC$\nXCG=Cg\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "CNY=CN¥\nEUR=€\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nUSD=$\nVND=₫\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=DBB\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSOS=S\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=DBB\nBRL=R$\nCAD=CA$\nCNY=CN¥\nDJF=Fdj\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSOS=S\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=DBB\nBRL=R$\nCAD=CA$\nCNY=CN¥\nETB=Br\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSOS=S\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBBD=DBB\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPHP=₱\nSOS=S\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ALL=Lekë\nAUD=A$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=ANG\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "ALL=Lekë\nAUD=A$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMKD=den\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=ANG\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BAM=КМ\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nMXN=MX$\nTWD=NT$\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "BAM=KM\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nMXN=MX$\nTWD=NT$\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "BBD=Bds$\nBMD=BM$\nBRL=BR$\nBSD=BS$\nBZD=BZ$\nCAD=CA$\nDKK=Dkr\nDOP=RD$\nEEK=Ekr\nEGP=EG£\nEUR=€\nIEP=IE£\nILS=₪\nISK=Ikr\nJMD=JM$\nMXN=MX$\nNOK=Nkr\nSEK=kr\nUSD=US$\nXAF=FCFA\nXCD=EC$\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nTZS=TSh\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCDF=FC\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nTZS=TSh\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nTZS=TSh\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKES=Ksh\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nTZS=TSh\nUGX=USh\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nLKR=Rs.\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nMYR=RM\nNZD=NZ$\nSGD=S$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤\u{A0}#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency, .text("\u{A0}")], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nMYR=RM\nNZD=NZ$\nSGD=$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Kg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTRY=₺\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols: "JPY=¥\nUAH=₴\nUAK=крб.\nXAF=FCFA\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nPKR=Rs\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nUZS=soʻm\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "#,##0.00\u{A0}¤",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [], suffix: [.text("\u{A0}"), .currency]),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNGN=₦\nNZD=NZ$\nPHP=₱\nRUB=₽\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=￦\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=¥\nEUR=€\nGBP=£\nHKD=HK$\nILR=ILS\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILR=ILS\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILR=ILS\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMOP=MOP$\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILR=ILS\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nSGD=$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=￦\nMXN=MX$\nNZD=NZ$\nTWD=$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=AU$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=¥\nKRW=₩\nMOP=MOP$\nMXN=MX$\nNZD=NZ$\nTWD=NT$\nUSD=US$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF"
        ),
        Unicode.CLDR.Currency.Data(
            pattern: Unicode.CLDR.Number.Pattern(
                text: "¤#,##0.00",
                positive: Unicode.CLDR.Number.Pattern.Affixes(prefix: [.currency], suffix: []),
                negative: nil,
                minimumIntegerDigits: 1,
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
                grouping: Unicode.CLDR.Number.Pattern.Grouping(primary: 3, secondary: 3)
            ),
            symbols:
                "AUD=A$\nBRL=R$\nCAD=CA$\nCNY=CN¥\nEUR=€\nGBP=£\nHKD=HK$\nILS=₪\nINR=₹\nJPY=JP¥\nKRW=₩\nMXN=MX$\nNZD=NZ$\nTHB=฿\nTWD=NT$\nUSD=$\nVND=₫\nXAF=FCFA\nXCD=EC$\nXCG=Cg.\nXOF=F\u{202F}CFA\nXPF=CFPF\nXXX=¤\nZAR=R"
        ),
    ]
}
