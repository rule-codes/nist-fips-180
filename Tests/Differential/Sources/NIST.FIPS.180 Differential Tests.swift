#if os(Linux)
    import Byte
    import Foundation
    import NIST_FIPS_180
    import Standard_Library_Extensions_Test_Support
    import Test_Differential
    import Testing

    @Suite(.hang)
    struct `NIST.FIPS.180 Differential Tests` {
        static let count = ProcessInfo.processInfo.environment["DIFFERENTIAL_INPUTS"].flatMap(UInt.init) ?? 10_000

        static let seed =
            ProcessInfo.processInfo.environment["DIFFERENTIAL_SEED"].flatMap(UInt64.init)
            ?? .random(in: .min ... .max)

        static func compare<Hasher>(
            _ algorithm: Test::Test.Differential.Libcrypto.Algorithm,
            block: Cardinal,
            _ hasher: Hasher,
            update: (inout Hasher, [Byte]) -> Void,
            finalize: (Hasher) -> [Byte]
        ) throws {
            let reference = try Test::Test.Differential.Libcrypto(algorithm)
            print("\(algorithm): \(count) inputs, seed \(seed)")
            try Test::Test.Differential.check(Test::Test.Property(count: Cardinal(count), seed: seed), block: block) { input in
                var whole = hasher
                update(&whole, input)
                var pieces = hasher
                let split = input.first.map { Int($0.bitPattern) % input.count } ?? 0
                update(&pieces, Array(input.prefix(split)))
                update(&pieces, Array(input.dropFirst(split)))
                let digest = finalize(whole)
                let joined = finalize(pieces)
                return joined == digest ? digest : joined
            } against: { (input: [Byte]) throws(Test::Test.Differential.Libcrypto.Error) in
                try reference(input)
            }
        }

        @Test
        func `SHA-1 is libcrypto's`() throws {
            try Self.compare(.sha1, block: 64, NIST.FIPS.`180`.SHA1.Hasher()) {
                $0.update($1)
            } finalize: {
                $0.finalize().bytes
            }
        }

        @Test
        func `SHA-224 is libcrypto's`() throws {
            try Self.compare(.sha224, block: 64, NIST.FIPS.`180`.SHA224.Hasher()) {
                $0.update($1)
            } finalize: {
                $0.finalize().bytes
            }
        }

        @Test
        func `SHA-256 is libcrypto's`() throws {
            try Self.compare(.sha256, block: 64, NIST.FIPS.`180`.SHA256.Hasher()) {
                $0.update($1)
            } finalize: {
                $0.finalize().bytes
            }
        }

        @Test
        func `SHA-384 is libcrypto's`() throws {
            try Self.compare(.sha384, block: 128, NIST.FIPS.`180`.SHA384.Hasher()) {
                $0.update($1)
            } finalize: {
                $0.finalize().bytes
            }
        }

        @Test
        func `SHA-512 is libcrypto's`() throws {
            try Self.compare(.sha512, block: 128, NIST.FIPS.`180`.SHA512.Hasher()) {
                $0.update($1)
            } finalize: {
                $0.finalize().bytes
            }
        }
    }
#endif
