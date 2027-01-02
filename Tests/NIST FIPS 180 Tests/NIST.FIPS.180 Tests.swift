import Byte
import Foundation
import Testing

@testable import NIST_FIPS_180

@Suite
struct `NIST.FIPS.180 Tests` {
    static let abc: [Byte] = [Byte](utf8: "abc")
    static let twoBlock: [Byte] = [Byte](utf8: "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq")
    static let twoBlock512: [Byte] = [Byte](
        utf8: "abcdefghbcdefghicdefghijdefghijkefghijklfghijklmghijklmn"
            + "hijklmnoijklmnopjklmnopqklmnopqrlmnopqrsmnopqrstnopqrstu"
    )

    @Suite
    struct Unit {
        @Test
        func `a digest holds its public count before its bytes`() throws {
            let count = try #require(MemoryLayout<NIST.FIPS.`180`.Digest>.offset(of: \.count))
            let storage = try #require(MemoryLayout<NIST.FIPS.`180`.Digest>.offset(of: \.storage))
            #expect(count < storage)
        }

        @Test
        func `sha256 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA256.digest([]).hex
                    == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
            )
            #expect(
                NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
            )
            #expect(
                NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.twoBlock).hex
                    == "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1"
            )
        }

        @Test
        func `sha1 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA1.digest([]).hex
                    == "da39a3ee5e6b4b0d3255bfef95601890afd80709"
            )
            #expect(
                NIST.FIPS.`180`.SHA1.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "a9993e364706816aba3e25717850c26c9cd0d89d"
            )
            #expect(
                NIST.FIPS.`180`.SHA1.digest(`NIST.FIPS.180 Tests`.twoBlock).hex
                    == "84983e441c3bd26ebaae4aa1f95129e5e54670f1"
            )
        }

        @Test
        func `sha224 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA224.digest([]).hex
                    == "d14a028c2a3a2bc9476102bb288234c415a2b01f828ea62ac5b3e42f"
            )
            #expect(
                NIST.FIPS.`180`.SHA224.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "23097d223405d8228642a477bda255b32aadbce4bda0b3f7e36c9da7"
            )
            #expect(
                NIST.FIPS.`180`.SHA224.digest(`NIST.FIPS.180 Tests`.twoBlock).hex
                    == "75388b16512776cc5dba5da1fd890150b0c6455cb4f58b1952522525"
            )
            #expect(
                NIST.FIPS.`180`.SHA224.digest([Byte](repeating: Byte(bitPattern: 0x61), count: 1_000_000)).hex
                    == "20794655980c91d8bbb4c1ea97618a4bf03f42581948b2ee4ee7ad67"
            )
        }

        @Test
        func `sha384 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA384.digest([]).hex
                    == "38b060a751ac96384cd9327eb1b1e36a21fdb71114be07434c0cc7bf63f6e1da274edebfe76f65fbd51ad2f14898b95b"
            )
            #expect(
                NIST.FIPS.`180`.SHA384.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "cb00753f45a35e8bb5a03d699ac65007272c32ab0eded1631a8b605a43ff5bed8086072ba1e7cc2358baeca134c825a7"
            )
            #expect(
                NIST.FIPS.`180`.SHA384.digest(`NIST.FIPS.180 Tests`.twoBlock512).hex
                    == "09330c33f71147e83d192fc782cd1b4753111b173b3b05d22fa08086e3b0f712fcc7c71a557e2db966c3e9fa91746039"
            )
        }

        @Test
        func `sha512_224 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA512.`224`.digest([]).hex
                    == "6ed0dd02806fa89e25de060c19d3ac86cabb87d6a0ddd05c333b84f4"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`224`.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "4634270f707b6a54daae7530460842e20e37ed265ceee9a43e8924aa"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`224`.digest(`NIST.FIPS.180 Tests`.twoBlock512).hex
                    == "23fec5bb94d60b23308192640b0c453335d664734fe40e7268674af9"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`224`.digest([Byte](repeating: Byte(bitPattern: 0x61), count: 1_000_000)).hex
                    == "37ab331d76f0d36de422bd0edeb22a28accd487b7a8453ae965dd287"
            )
        }

        @Test
        func `sha512_256 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA512.`256`.digest([]).hex
                    == "c672b8d1ef56ed28ab87c3622c5114069bdd3ad7b8f9737498d0c01ecef0967a"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`256`.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "53048e2681941ef99b2e29b76b4c7dabe4c2d0c634fc6d46e0e2f13107e7af23"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`256`.digest(`NIST.FIPS.180 Tests`.twoBlock512).hex
                    == "3928e184fb8690f840da3988121d31be65cb9d3ef83ee6146feac861e19b563a"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.`256`.digest([Byte](repeating: Byte(bitPattern: 0x61), count: 1_000_000)).hex
                    == "9a59a052930187a97038cae692f30708aa6491923ef5194394dc68d56c74fb21"
            )
        }

        @Test
        func `sha512 matches the standards vectors`() {
            #expect(
                NIST.FIPS.`180`.SHA512.digest([]).hex
                    == "cf83e1357eefb8bdf1542850d66d8007d620e4050b5715dc83f4a921d36ce9ce47d0d13c5d85f2b0ff8318d2877eec2f63b931bd47417a81a538327af927da3e"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.digest(`NIST.FIPS.180 Tests`.abc).hex
                    == "ddaf35a193617abacc417349ae20413112e6fa4e89a97ea20a9eeee64b55d39a2192992a274fc1a836ba3c23a3feebbd454d4423643ce80e2a9ac94fa54ca49f"
            )
            #expect(
                NIST.FIPS.`180`.SHA512.digest(`NIST.FIPS.180 Tests`.twoBlock512).hex
                    == "8e959b75dae313da8cf4f72814fc143f8f7779c6eb9f7fa17299aeadb6889018501d289e4900f7e4331b99dec4b5433ac7d329eeb6dd26545e96e55b874be909"
            )
        }
    }

    @Suite
    struct `Edge Case` {
        @Test
        func `digests differ when any one byte differs`() {
            let digest = NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.abc)
            #expect(NIST.FIPS.`180`.Digest(bytes: digest.bytes) == digest)
            for position in digest.bytes.indices {
                var bytes = digest.bytes
                bytes[position] = Byte(bitPattern: bytes[position].bitPattern ^ 0x01)
                #expect(NIST.FIPS.`180`.Digest(bytes: bytes) != digest)
            }
        }

        @Test
        func `hex parse is the exact inverse of hex rendering`() {
            let digest = NIST.FIPS.`180`.SHA1.digest(`NIST.FIPS.180 Tests`.abc)
            #expect(NIST.FIPS.`180`.Digest(hex: digest.hex) == digest)
        }

        @Test
        func `hex parse refuses non-lowercase, odd, and non-hex input`() {
            #expect(NIST.FIPS.`180`.Digest(hex: "A9993E364706816ABA3E25717850C26C9CD0D89D") == nil)
            #expect(NIST.FIPS.`180`.Digest(hex: "a9993e364706816aba3e25717850c26c9cd0d89") == nil)
            #expect(NIST.FIPS.`180`.Digest(hex: "g9993e364706816aba3e25717850c26c9cd0d89d") == nil)
        }

        @Test
        func `digest lengths match the standard`() {
            #expect(NIST.FIPS.`180`.SHA1.digest([]).count == NIST.FIPS.`180`.SHA1.digestLength)
            #expect(NIST.FIPS.`180`.SHA256.digest([]).count == NIST.FIPS.`180`.SHA256.digestLength)
            #expect(NIST.FIPS.`180`.SHA384.digest([]).count == NIST.FIPS.`180`.SHA384.digestLength)
            #expect(NIST.FIPS.`180`.SHA512.digest([]).count == NIST.FIPS.`180`.SHA512.digestLength)
        }

        @Test
        func `negative control refuses a corrupted vector`() {

            #expect(
                NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.abc).hex
                    != "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ae"
            )
        }
    }

    @Suite
    struct Integration {
        @Test
        func `digest round trips through hex and equality`() {
            let left = NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.abc)
            let right = NIST.FIPS.`180`.SHA256.digest(`NIST.FIPS.180 Tests`.abc)
            #expect(left == right)
            #expect(left.hex.count == 2 * NIST.FIPS.`180`.SHA256.digestLength)
        }
    }
}

extension `NIST.FIPS.180 Tests` {
    @Test
    func `A digest fed in pieces is the digest of the whole message`() {
        let message = (0..<100_000).map { Byte(bitPattern: UInt8(truncatingIfNeeded: $0 &* 31)) }
        var hasher = NIST.FIPS.`180`.SHA256.Hasher()
        var start = 0
        for size in [0, 1, 63, 64, 65, 4096, 30_000] {
            hasher.update(Array(message[start..<start + size]))
            start += size
        }
        let rest: [UInt8] = message[start...].map(\.bitPattern)
        hasher.update(rest.span.bytes)
        #expect(hasher.finalize() == NIST.FIPS.`180`.SHA256.digest(message))
        #expect(NIST.FIPS.`180`.SHA256.Hasher().finalize().hex == NIST.FIPS.`180`.SHA256.digest([]).hex)
    }
}

extension `NIST.FIPS.180 Tests` {
    static let pieces = [0, 1, 55, 56, 63, 64, 65, 111, 112, 127, 128, 129, 4096, 30_000]

    static let message = (0..<100_000).map { Byte(bitPattern: UInt8(truncatingIfNeeded: $0 &* 31)) }

    @Test
    func `A SHA-1, SHA-384 or SHA-512 digest fed in pieces is the digest of the whole message`() {
        var sha1 = NIST.FIPS.`180`.SHA1.Hasher()
        var sha384 = NIST.FIPS.`180`.SHA384.Hasher()
        var sha512 = NIST.FIPS.`180`.SHA512.Hasher()
        var start = 0
        for size in Self.pieces {
            let piece = Array(Self.message[start..<start + size])
            sha1.update(piece)
            sha384.update(piece)
            sha512.update(piece)
            start += size
        }
        let rest: [UInt8] = Self.message[start...].map(\.bitPattern)
        sha1.update(rest.span.bytes)
        sha384.update(rest.span.bytes)
        sha512.update(rest.span.bytes)
        #expect(sha1.finalize() == NIST.FIPS.`180`.SHA1.digest(Self.message))
        #expect(sha384.finalize() == NIST.FIPS.`180`.SHA384.digest(Self.message))
        #expect(sha512.finalize() == NIST.FIPS.`180`.SHA512.digest(Self.message))
    }

    @Test
    func `A digest holds its bytes in its count, its span and its array`() {
        let digest = NIST.FIPS.`180`.SHA384.digest(Self.abc)
        let bytes = digest.bytes
        #expect(digest.count == 48)
        #expect(digest.span.count == 48)
        #expect(digest.span[47] == bytes[47])
        #expect(NIST.FIPS.`180`.Digest(bytes: bytes) == digest)
        #expect(NIST.FIPS.`180`.Digest(bytes: bytes)?.hashValue == digest.hashValue)
        #expect(NIST.FIPS.`180`.Digest(bytes: Array(bytes[..<32])) != digest)
    }

    @Test
    func `Bytes are a digest only when they are as many as a digest of the standard holds`() {
        let counts = (0...130).filter { NIST.FIPS.`180`.Digest(bytes: Array(Self.message[0..<$0])) != nil }
        #expect(counts == [20, 28, 32, 48, 64])
        #expect(NIST.FIPS.`180`.Digest.lengths == [20, 28, 32, 48, 64])
    }

    @Test
    func `A SHA-512 hash taken as 64 bit patterns holds each byte of its digest`() {
        for length in [0, 1, 111, 112, 127, 128, 129] {
            var hasher = NIST.FIPS.`180`.SHA512.Hasher()
            hasher.update(Array(Self.message[0..<length]))
            let patterns = hasher.finalize(as: UInt8.self)
            #expect(patterns.indices.map { patterns[$0] } == [UInt8](bitPatterns: hasher.finalize()))
        }
    }

    @Test
    func `An array of a digest's bit patterns holds each of its bytes`() {
        let digest = NIST.FIPS.`180`.SHA384.digest(Self.abc)
        #expect([UInt8](bitPatterns: digest) == digest.bytes.map(\.bitPattern))
    }
}

extension `NIST.FIPS.180 Tests` {
    @Test
    func `A SHA-256 digest of bytes read where they lie is the digest of their array`() {
        #expect(NIST.FIPS.`180`.SHA256.digest("abc".utf8.span.bytes) == NIST.FIPS.`180`.SHA256.digest(Self.abc))
    }

    @Test
    func `A digest is coded as its hex, and text that is no digest is refused`() throws {
        let digest = NIST.FIPS.`180`.SHA256.digest(Self.abc)
        let coded = try JSONEncoder().encode([digest])
        #expect(String(decoding: coded, as: UTF8.self) == "[\"\(digest.hex)\"]")
        #expect(try JSONDecoder().decode([NIST.FIPS.`180`.Digest].self, from: coded) == [digest])
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([NIST.FIPS.`180`.Digest].self, from: Data("[\"abc\"]".utf8))
        }
    }
}

extension `NIST.FIPS.180 Tests` {
    @Test
    func `Every split of a message into three pieces gives the same SHA-224 digest`() {
        let message = Array(Self.message[0..<130])
        let whole = NIST.FIPS.`180`.SHA224.digest(message)
        for first in 0...message.count {
            for second in first...message.count {
                var hasher = NIST.FIPS.`180`.SHA224.Hasher()
                hasher.update(Array(message[..<first]))
                hasher.update(Array(message[first..<second]))
                let rest: [UInt8] = message[second...].map(\.bitPattern)
                hasher.update(rest.span.bytes)
                #expect(hasher.finalize() == whole)
            }
        }
        var single = NIST.FIPS.`180`.SHA224.Hasher()
        for byte in message { single.update([byte]) }
        #expect(single.finalize() == whole)
    }

    @Test
    func `Text is a SHA-224 digest when it parses with that length`() {
        let digest = NIST.FIPS.`180`.SHA224.digest(Self.abc)
        #expect(digest.count == NIST.FIPS.`180`.SHA224.digestLength)
        #expect(NIST.FIPS.`180`.Digest(hex: digest.hex) == digest)
        #expect(NIST.FIPS.`180`.Digest(hex: digest.hex.uppercased()) == nil)
        #expect(NIST.FIPS.`180`.Digest(hex: String(digest.hex.dropLast())) == nil)
        #expect(NIST.FIPS.`180`.Digest(hex: String(digest.hex.dropLast(2))) == nil)
    }
}
