import Testing

enum ACVP {

    static let repository = "https://github.com/usnistgov/ACVP-Server"
    static let commit = "3adf0837732eab0f801b387692b2db2166687208"
    static let licence = "the notice of NIST, the source, with a copy in ../../NIST FIPS 180 Tests/Fixtures/ACVP LICENSE"

    struct Long: Sendable, CustomTestStringConvertible {
        let id: Int
        let content: String
        let contentLength: Int
        let fullLength: Int
        let digest: String

        var testDescription: String { "\(id): \(fullLength) bits" }
    }
}

extension ACVP.Long {

    static let sha256: [ACVP.Long] = [
        ACVP.Long(
            id: 515,
            content: "AC85D0E574EB75D2",
            contentLength: 64,
            fullLength: 68_719_476_736,
            digest: "1A6A5F72B80A7527EF0A255C7CD5A7E7E63BA04D27C1B9C13A05234AD718E05B"
        ),
        ACVP.Long(
            id: 516,
            content: "99F56544DCD9CD5D",
            contentLength: 64,
            fullLength: 17_179_869_184,
            digest: "1876CD0B75219A81E50F709ABBA8F706F248CD7F872B2B4E4B44252692A97FF9"
        ),
        ACVP.Long(
            id: 517,
            content: "561234D8AB50F896",
            contentLength: 64,
            fullLength: 34_359_738_368,
            digest: "1511CE1866CA94C09DF12DD61B77591CCCDCB0DCC8051AD634AE80BF0360B4D1"
        ),
    ]

    static let sha384: [ACVP.Long] = [
        ACVP.Long(
            id: 1027,
            content: "E1B834B03BFA0B7A",
            contentLength: 64,
            fullLength: 68_719_476_736,
            digest: "008F070FC839BF9C5D7943102FD32DB798C69146835EACCCD7098B0A217FA55369532DC7F99AA1B81C6B6573050FBFC7"
        ),
        ACVP.Long(
            id: 1028,
            content: "2DEDEDBE87F4F050",
            contentLength: 64,
            fullLength: 17_179_869_184,
            digest: "E52D30DF1CED692A7CA0ADA3EA1C4B7C8588A9221CE279E9E2B9AFCDF99E19CFB6F2F6805957B6DD04A50704FE326072"
        ),
        ACVP.Long(
            id: 1029,
            content: "D18B021E29721307",
            contentLength: 64,
            fullLength: 34_359_738_368,
            digest: "D5503C10000C925DB2A3796DDB56EFE8867A9538940E476746633CBAE3DCFD3F04B070A5E505365A411EFA61757D0892"
        ),
    ]

    static let sha512: [ACVP.Long] = [
        ACVP.Long(
            id: 1026,
            content: "2E22DDF7D66508EE",
            contentLength: 64,
            fullLength: 17_179_869_184,
            digest: "4A9161393F3195330BF46AC7276584568DAAECA998BDC532F16D9FE9EB56876A4BDD1B73339F4F2E5BD150032CF5B31EEA57E3ACF161C5AAFE61C90D8F70F63F"
        ),
        ACVP.Long(
            id: 1028,
            content: "03A5DE28E1FA1C31",
            contentLength: 64,
            fullLength: 34_359_738_368,
            digest: "05040E38FE75FEE2BE12C4195478DA081D61740582EE40F28A64F810740597DB34BE18CBFE4E50F7B06FF977CFD4A05020A5042A9A91D49FB7A16982D130951D"
        ),
        ACVP.Long(
            id: 1029,
            content: "8E4E931B3D4B10F1",
            contentLength: 64,
            fullLength: 68_719_476_736,
            digest: "A8F33A68280013A3AF41C1CE83AB7A32E7BACA86C733D6846433EB0126B96045CF0ABCCD5C3B92343716EDA13CE4CC5AC12B89EF8343F4E0304243938389F990"
        ),
    ]
}
