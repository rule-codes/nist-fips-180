extension NIST.FIPS.`180`.Digest {
    enum Length: UInt8, CaseIterable {
        case sha1 = 20
        case sha224 = 28
        case sha256 = 32
        case sha384 = 48
        case sha512 = 64
    }
}

extension NIST.FIPS.`180`.Digest.Length {
    var count: Int { Int(rawValue) }

    init?(count: Int) {
        guard let length = UInt8(exactly: count).flatMap(Self.init(rawValue:)) else { return nil }
        self = length
    }
}
