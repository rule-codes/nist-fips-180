public import Byte

extension NIST.FIPS.`180` {

    public struct Tail: Sendable, Hashable {
        public let count: Count
        let padded: UInt8

        public init(leading count: Count, of byte: Byte) {
            self.count = count
            let end: UInt8 = 0x80 >> count.rawValue
            padded = byte.bitPattern & ~(end &<< 1 &- 1) | end
        }
    }
}
