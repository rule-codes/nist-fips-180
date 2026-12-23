public import Byte
public import Standard_Library_Extensions_Span

extension NIST.FIPS.`180` {

    public enum SHA256 {}
}

extension NIST.FIPS.`180`.SHA256 {

    public static let digestLength = 32

    public static func digest(_ bytes: borrowing Span.Raw) -> NIST.FIPS.`180`.Digest {
        var hasher = Hasher()
        hasher.update(bytes)
        return hasher.finalize()
    }

    public static func digest(_ bytes: [Byte]) -> NIST.FIPS.`180`.Digest {
        var hasher = Hasher()
        hasher.update(bytes)
        return hasher.finalize()
    }
}
