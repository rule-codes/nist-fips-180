import Byte
import NIST_FIPS_180
import Testing

// Messages of 2, 4 and 8 GiB, which only an optimised build hashes in reasonable time; this package is tested in
// release. The vector of 1 GiB runs in every build, in NIST FIPS 180 Tests.
@Suite(.timeLimit(.minutes(120)))
struct `NIST.FIPS.180 Long Data Tests` {

    static func bytes(_ hex: String) -> [Byte] {
        let digits = hex.compactMap { $0.hexDigitValue.map { UInt8(truncatingIfNeeded: $0) } }
        return stride(from: 0, to: digits.count, by: 2).map { Byte(bitPattern: digits[$0] << 4 | digits[$0 + 1]) }
    }

    static func feed(_ test: ACVP.Long, _ update: ([Byte]) -> Void) {
        let content = bytes(test.content)
        let block = Array((0..<131_072).map { _ in content }.joined())
        for _ in 0..<(test.fullLength / 8 / block.count) {
            update(block)
        }
    }

    @Test(arguments: ACVP.Long.sha256)
    func `SHA2-256 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA256.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.Long.sha384)
    func `SHA2-384 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA384.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.Long.sha512)
    func `SHA2-512 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA512.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }
}
