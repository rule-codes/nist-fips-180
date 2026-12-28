public import Byte
public import Standard_Library_Extensions_Span

extension NIST.FIPS.`180`.SHA1 {
    public struct Hasher: Sendable {
        var h0: UInt32 = 0x6745_2301
        var h1: UInt32 = 0xefcd_ab89
        var h2: UInt32 = 0x98ba_dcfe
        var h3: UInt32 = 0x1032_5476
        var h4: UInt32 = 0xc3d2_e1f0
        var buffer = InlineArray<64, UInt8>(repeating: 0)
        var totalBytes: UInt64 = 0

        public init() {}
    }
}

extension NIST.FIPS.`180`.SHA1.Hasher {

    public mutating func update(_ bytes: borrowing Span.Raw) {
        let message = Span<UInt8>(viewing: copy bytes)
        let count = message.count
        let held = Int(truncatingIfNeeded: totalBytes) & 63
        totalBytes &+= UInt64(truncatingIfNeeded: count)
        var offset = 0
        if held > 0 {
            for slot in held..<64 {
                guard offset < message.count else { return }
                buffer[slot] = message[offset]
                offset += 1
            }
            compressBuffer()
        }
        let whole = (count &- offset) / 64
        compress(bytes, from: offset, blocks: whole)
        offset = (offset &+ whole &* 64) & Int.max
        let start = offset
        while offset < message.count {
            buffer[(offset &- start) & 63] = message[offset]
            offset += 1
        }
    }

    public mutating func update(_ bytes: [Byte]) {
        unsafe update(bytes.span.bytes)
    }

    private mutating func compressBuffer() {
        let block = buffer
        compress(block.span.bytes, from: 0, blocks: 1)
    }

    private mutating func compress(_ bytes: borrowing Span.Raw, from offset: Int, blocks: Int) {
        var start = offset
        let end = offset &+ blocks &* 64
        while start < end {
            var w: InlineArray<16, UInt32> = bytes.words(at: start)
            for slot in w.indices {
                w[slot] = w[slot].bigEndian
            }
            var a = h0
            var b = h1
            var c = h2
            var d = h3
            var e = h4

            var round = 0
            while round < 20 {
                Self.choose(a, &b, c, d, &e, 0x5a82_7999 &+ Self.word(&w, round))
                Self.choose(e, &a, b, c, &d, 0x5a82_7999 &+ Self.word(&w, round &+ 1))
                Self.choose(d, &e, a, b, &c, 0x5a82_7999 &+ Self.word(&w, round &+ 2))
                Self.choose(c, &d, e, a, &b, 0x5a82_7999 &+ Self.word(&w, round &+ 3))
                Self.choose(b, &c, d, e, &a, 0x5a82_7999 &+ Self.word(&w, round &+ 4))
                round &+= 5
            }
            while round < 40 {
                Self.parity(a, &b, c, d, &e, 0x6ed9_eba1 &+ Self.word(&w, round))
                Self.parity(e, &a, b, c, &d, 0x6ed9_eba1 &+ Self.word(&w, round &+ 1))
                Self.parity(d, &e, a, b, &c, 0x6ed9_eba1 &+ Self.word(&w, round &+ 2))
                Self.parity(c, &d, e, a, &b, 0x6ed9_eba1 &+ Self.word(&w, round &+ 3))
                Self.parity(b, &c, d, e, &a, 0x6ed9_eba1 &+ Self.word(&w, round &+ 4))
                round &+= 5
            }
            while round < 60 {
                Self.majority(a, &b, c, d, &e, 0x8f1b_bcdc &+ Self.word(&w, round))
                Self.majority(e, &a, b, c, &d, 0x8f1b_bcdc &+ Self.word(&w, round &+ 1))
                Self.majority(d, &e, a, b, &c, 0x8f1b_bcdc &+ Self.word(&w, round &+ 2))
                Self.majority(c, &d, e, a, &b, 0x8f1b_bcdc &+ Self.word(&w, round &+ 3))
                Self.majority(b, &c, d, e, &a, 0x8f1b_bcdc &+ Self.word(&w, round &+ 4))
                round &+= 5
            }
            while round < 80 {
                Self.parity(a, &b, c, d, &e, 0xca62_c1d6 &+ Self.word(&w, round))
                Self.parity(e, &a, b, c, &d, 0xca62_c1d6 &+ Self.word(&w, round &+ 1))
                Self.parity(d, &e, a, b, &c, 0xca62_c1d6 &+ Self.word(&w, round &+ 2))
                Self.parity(c, &d, e, a, &b, 0xca62_c1d6 &+ Self.word(&w, round &+ 3))
                Self.parity(b, &c, d, e, &a, 0xca62_c1d6 &+ Self.word(&w, round &+ 4))
                round &+= 5
            }

            h0 &+= a
            h1 &+= b
            h2 &+= c
            h3 &+= d
            h4 &+= e
            start &+= 64
        }
    }

    @inline(__always)
    private static func word(_ w: inout InlineArray<16, UInt32>, _ round: Int) -> UInt32 {
        let slot = round & 15
        if round >= 16 {
            let x = w[(round &+ 13) & 15] ^ w[(round &+ 8) & 15] ^ w[(round &+ 2) & 15] ^ w[slot]
            w[slot] = (x &<< 1) | (x &>> 31)
        }
        return w[slot]
    }

    @inline(__always)
    private static func choose(_ a: UInt32, _ b: inout UInt32, _ c: UInt32, _ d: UInt32, _ e: inout UInt32, _ added: UInt32) {
        e &+= ((a &<< 5) | (a &>> 27)) &+ (d ^ (b & (c ^ d))) &+ added
        b = (b &<< 30) | (b &>> 2)
    }

    @inline(__always)
    private static func parity(_ a: UInt32, _ b: inout UInt32, _ c: UInt32, _ d: UInt32, _ e: inout UInt32, _ added: UInt32) {
        e &+= ((a &<< 5) | (a &>> 27)) &+ (b ^ c ^ d) &+ added
        b = (b &<< 30) | (b &>> 2)
    }

    @inline(__always)
    private static func majority(_ a: UInt32, _ b: inout UInt32, _ c: UInt32, _ d: UInt32, _ e: inout UInt32, _ added: UInt32) {
        e &+= ((a &<< 5) | (a &>> 27)) &+ ((b & c) | (d & (b | c))) &+ added
        b = (b &<< 30) | (b &>> 2)
    }

    public func finalize() -> NIST.FIPS.`180`.Digest {
        finalize(padded: 0x80, tailBits: 0)
    }

    public func finalize(appending tail: NIST.FIPS.`180`.Tail) -> NIST.FIPS.`180`.Digest {
        finalize(padded: tail.padded, tailBits: tail.count.rawValue)
    }

    private func finalize(padded: UInt8, tailBits: UInt8) -> NIST.FIPS.`180`.Digest {
        var copy = self
        let bitLength = totalBytes &* 8 | UInt64(truncatingIfNeeded: tailBits)
        let end = Int(truncatingIfNeeded: totalBytes) & 63
        copy.buffer[end] = padded
        for index in (end + 1)..<64 {
            copy.buffer[index] = 0
        }
        if end >= 56 {
            copy.compressBuffer()
            for index in 0..<56 {
                copy.buffer[index] = 0
            }
        }
        for index in 0..<8 {
            copy.buffer[56 + index] = UInt8(truncatingIfNeeded: bitLength >> (56 - index * 8))
        }
        copy.compressBuffer()
        var digest = NIST.FIPS.`180`.Digest(length: .sha1)
        digest.store(copy.h0, at: 0)
        digest.store(copy.h1, at: 4)
        digest.store(copy.h2, at: 8)
        digest.store(copy.h3, at: 12)
        digest.store(copy.h4, at: 16)
        return digest
    }
}
