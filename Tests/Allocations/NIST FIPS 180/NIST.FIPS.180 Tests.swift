#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NIST_FIPS_180
    import Testing

    extension Allocations {
        @Test
        func `NIST.FIPS.180.SHA1.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA1.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA1.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA1.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA1.Hasher()
            Self.record("NIST.FIPS.`180`.SHA1.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA256.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA256.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA256.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA256.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA256.Hasher()
            Self.record("NIST.FIPS.`180`.SHA256.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA224.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            Self.record("NIST.FIPS.`180`.SHA224.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA224.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA224.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA224.Hasher()
            Self.record("NIST.FIPS.`180`.SHA224.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA384.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA384.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA384.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA384.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA384.Hasher()
            Self.record("NIST.FIPS.`180`.SHA384.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA512.224.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA512.`224`.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA512.`224`.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA512.224.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA512.`224`.Hasher()
            Self.record("NIST.FIPS.`180`.SHA512.`224`.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA512.256.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA512.`256`.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA512.`256`.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA512.256.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA512.`256`.Hasher()
            Self.record("NIST.FIPS.`180`.SHA512.`256`.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA512.digest(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100_000)
            Self.record("NIST.FIPS.`180`.SHA512.digest(_: Span.Raw)", expected: 0) {
                Benchmark.consume(NIST.FIPS.`180`.SHA512.digest(message.span.bytes))
            }
        }

        @Test
        func `NIST.FIPS.180.SHA512.Hasher.update(_: Span.Raw)`() {
            let message = [UInt8](repeating: 0x61, count: 100)
            var hasher = NIST.FIPS.`180`.SHA512.Hasher()
            Self.record("NIST.FIPS.`180`.SHA512.Hasher.update(_: Span.Raw)", expected: 0) {
                hasher.update(message.span.bytes)
            }
            Benchmark.consume(hasher.finalize())
        }

        @Test
        func `NIST.FIPS.180.SHA512.Hasher.finalize(as: UInt8.Type)`() {
            let hasher = NIST.FIPS.`180`.SHA512.Hasher()
            Self.record("NIST.FIPS.`180`.SHA512.Hasher.finalize(as: UInt8.Type)", expected: 0) {
                Benchmark.consume(hasher.finalize(as: UInt8.self))
            }
        }
    }
#endif
