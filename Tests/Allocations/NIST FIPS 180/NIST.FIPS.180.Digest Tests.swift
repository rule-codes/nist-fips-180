#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import NIST_FIPS_180
    import Foundation
    import Testing

    extension Allocations {
        @Test
        func `NIST.FIPS.180.Digest.init(bytes:)`() {
            let bytes = [Byte](repeating: Byte(bitPattern: 0x61), count: 32)
            Self.record("NIST.FIPS.`180`.Digest.init(bytes:)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.Digest(bytes: bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.bytes`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("NIST.FIPS.`180`.Digest.bytes", expected: 1) {
                Benchmark.consume(digest.bytes)
            }
        }

        @Test
        func `Array(bitPatterns: NIST.FIPS.180.Digest)`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("Swift.Array.init(bitPatterns:)", expected: 1) {
                Benchmark.consume([UInt8](bitPatterns: digest))
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.span`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("NIST.FIPS.`180`.Digest.span", expected: 0) {
                Benchmark.consume(digest.span.count)
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.hex`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("NIST.FIPS.`180`.Digest.hex", expected: 1) {
                Benchmark.consume(digest.hex)
            }
        }

        @Test
        func `NIST.FIPS.180.Digest equality`() {
            let left = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            let right = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("NIST.FIPS.`180`.Digest.==(_:_:)", expected: 0) {
                Benchmark.consume(left == right)
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.hash(into:)`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            Self.record("NIST.FIPS.`180`.Digest.hash(into:)", expected: 0) {
                var hasher = Swift.Hasher()
                digest.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.encode(to:)`() {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            let encoder = JSONEncoder()
            Self.record("NIST.FIPS.`180`.Digest.encode(to:)", expected: 6) {
                do { Benchmark.consume(try encoder.encode(digest)) } catch {}
            }
        }

        @Test
        func `NIST.FIPS.180.Digest.init(from:)`() throws {
            let digest = NIST.FIPS.`180`.Digest(bytes: [Byte](repeating: Byte(bitPattern: 0x61), count: 32))
            let data = try JSONEncoder().encode(digest)
            let decoder = JSONDecoder()
            Self.record("NIST.FIPS.`180`.Digest.init(from:)", expected: 6) {
                do { Benchmark.consume(try decoder.decode(NIST.FIPS.`180`.Digest.self, from: data)) } catch {}
            }
        }
    }
#endif
