public import Byte
public import Standard_Library_Extensions_Span

extension NIST.FIPS.`180`.SHA512.`256` {
    public struct Hasher: Sendable {
        var base = NIST.FIPS.`180`.SHA512.Hasher(
            initial: (
                0x2231_2194_fc2b_f72c, 0x9f55_5fa3_c84c_64c2, 0x2393_b86b_6f53_b151, 0x9638_7719_5940_eabd,
                0x9628_3ee2_a88e_ffe3, 0xbe5e_1e25_5386_3992, 0x2b01_99fc_2c85_b8aa, 0x0eb7_2ddc_81c5_2ca2
            ),
            length: .sha256
        )

        public init() {}
    }
}

extension NIST.FIPS.`180`.SHA512.`256`.Hasher {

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
