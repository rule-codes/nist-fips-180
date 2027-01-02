public import Byte
public import Standard_Library_Extensions_Span

extension NIST.FIPS.`180`.SHA512.`224` {
    public struct Hasher: Sendable {
        var base = NIST.FIPS.`180`.SHA512.Hasher(
            initial: (
                0x8c3d_37c8_1954_4da2, 0x73e1_9966_89dc_d4d6, 0x1dfa_b7ae_32ff_9c82, 0x679d_d514_582f_9fcf,
                0x0f6d_2b69_7bd4_4da8, 0x77e3_6f73_04c4_8942, 0x3f9d_85a8_6a1d_36c8, 0x1112_e6ad_91d6_92a1
            ),
            length: .sha224
        )

        public init() {}
    }
}

extension NIST.FIPS.`180`.SHA512.`224`.Hasher {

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
