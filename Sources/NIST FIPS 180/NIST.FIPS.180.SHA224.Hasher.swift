public import Byte
public import Standard_Library_Extensions_Span

extension NIST.FIPS.`180`.SHA224 {
    public struct Hasher: Sendable {
        var base = NIST.FIPS.`180`.SHA256.Hasher(
            initial: (
                0xc105_9ed8, 0x367c_d507, 0x3070_dd17, 0xf70e_5939, 0xffc0_0b31, 0x6858_1511, 0x64f9_8fa7,
                0xbefa_4fa4
            ),
            length: .sha224
        )

        public init() {}
    }
}

extension NIST.FIPS.`180`.SHA224.Hasher {

    public mutating func update(_ bytes: borrowing Span.Raw) {
        base.update(bytes)
    }

    public mutating func update(_ bytes: [Byte]) {
        base.update(bytes)
    }

    public func finalize() -> NIST.FIPS.`180`.Digest {
        base.finalize()
    }

    public func finalize(appending tail: NIST.FIPS.`180`.Tail) -> NIST.FIPS.`180`.Digest {
        base.finalize(appending: tail)
    }
}
