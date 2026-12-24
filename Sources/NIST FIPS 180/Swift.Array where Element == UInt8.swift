internal import Byte

extension Swift.Array where Element == UInt8 {

    public init(bitPatterns digest: NIST.FIPS.`180`.Digest) {
        let bytes = digest.span
        self.init()
        reserveCapacity(bytes.count)
        for index in bytes.indices {
            append(bytes[index].bitPattern)
        }
    }
}
