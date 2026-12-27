import Byte
import NIST_FIPS_180
import Standard_Library_Extensions_Test_Support
import Testing

@Suite(.hang)
struct `NIST.FIPS.180 ACVP Tests` {

    static func bytes(_ hex: String) -> [Byte] {
        var result: [Byte] = []
        var high: UInt8?
        for character in hex {
            let value = UInt8(truncatingIfNeeded: character.hexDigitValue ?? 0)
            if let first = high {
                result.append(Byte(bitPattern: first << 4 | value))
                high = nil
            } else {
                high = value
            }
        }
        return result
    }

    static func message(_ test: ACVP.Message) -> [Byte] {
        Array(bytes(test.message).prefix(test.length / 8))
    }

    static func tail(_ test: ACVP.Message) -> NIST.FIPS.`180`.Tail? {
        guard let count = NIST.FIPS.`180`.Tail.Count(rawValue: UInt8(truncatingIfNeeded: test.length % 8)) else {
            return nil
        }
        return NIST.FIPS.`180`.Tail(leading: count, of: bytes(test.message)[test.length / 8])
    }

    static func digests(of chain: ACVP.Chain, _ digest: ([Byte]) -> NIST.FIPS.`180`.Digest) -> [String] {
        var seed = bytes(chain.seed)
        let length = seed.count
        var results: [String] = []
        for _ in chain.digests.indices {
            var first = seed
            var second = seed
            var third = seed
            var last = digest([])
            for _ in 0..<1000 {
                var message = first + second + third
                if chain.version == .alternate {
                    message.append(
                        contentsOf: repeatElement(Byte(bitPattern: 0), count: max(0, length - message.count))
                    )
                    message.removeLast(message.count - length)
                }
                last = digest(message)
                first = second
                second = third
                third = last.bytes
            }
            seed = third
            results.append(last.hex.uppercased())
        }
        return results
    }

    static func feed(_ test: ACVP.Long, _ update: ([Byte]) -> Void) {
        let content = bytes(test.content)
        let block = Array((0..<131_072).map { _ in content }.joined())
        for _ in 0..<(test.fullLength / 8 / block.count) {
            update(block)
        }
    }

    @Test
    func `the SHA-256 and SHA-512 sample messages are whole bytes`() {
        let partial = (ACVP.SHA256.messages + ACVP.SHA512.messages).filter { !$0.isWholeBytes }
        #expect(partial.isEmpty)
    }

    @Test(arguments: ACVP.SHA256.messages)
    func `SHA2-256 gives the digest NIST states`(test: ACVP.Message) {
        #expect(NIST.FIPS.`180`.SHA256.digest(Self.message(test)).hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.SHA384.messages)
    func `SHA2-384 gives the digest NIST states`(test: ACVP.Message) {
        var hasher = NIST.FIPS.`180`.SHA384.Hasher()
        hasher.update(Self.message(test))
        let digest = if let tail = Self.tail(test) { hasher.finalize(appending: tail) } else { hasher.finalize() }
        #expect(digest.hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.SHA512.messages)
    func `SHA2-512 gives the digest NIST states`(test: ACVP.Message) {
        #expect(NIST.FIPS.`180`.SHA512.digest(Self.message(test)).hex.uppercased() == test.digest)
    }

    @Test
    func `SHA2-256 gives the Monte Carlo digests NIST states`() {
        let chain = ACVP.SHA256.chain
        #expect(Self.digests(of: chain) { NIST.FIPS.`180`.SHA256.digest($0) } == chain.digests)
    }

    @Test
    func `SHA2-384 gives the Monte Carlo digests NIST states`() {
        let chain = ACVP.SHA384.chain
        #expect(Self.digests(of: chain) { NIST.FIPS.`180`.SHA384.digest($0) } == chain.digests)
    }

    @Test
    func `SHA2-512 gives the Monte Carlo digests NIST states`() {
        let chain = ACVP.SHA512.chain
        #expect(Self.digests(of: chain) { NIST.FIPS.`180`.SHA512.digest($0) } == chain.digests)
    }

    @Test(arguments: ACVP.SHA256.long)
    func `SHA2-256 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA256.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.SHA384.long)
    func `SHA2-384 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA384.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }

    @Test(arguments: ACVP.SHA512.long)
    func `SHA2-512 gives the long-data digest NIST states`(test: ACVP.Long) {
        var hasher = NIST.FIPS.`180`.SHA512.Hasher()
        Self.feed(test) { hasher.update($0) }
        #expect(hasher.finalize().hex.uppercased() == test.digest)
    }
}
