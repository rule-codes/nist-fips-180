public import Byte

extension NIST.FIPS.`180` {

    public struct Digest: Sendable {
        var storage: InlineArray<64, Byte>

        public let count: Int

        init(length: Length) {
            storage = InlineArray(repeating: Byte(bitPattern: 0))
            count = length.count
        }

        public init?(bytes: [Byte]) {
            guard let length = Length(count: bytes.count) else { return nil }
            self.init(length: length)
            for index in bytes.indices {
                storage[index & 63] = bytes[index]
            }
        }
    }
}

extension NIST.FIPS.`180`.Digest {
    mutating func store(_ word: UInt32, at offset: Int) {
        storage[offset] = Byte(bitPattern: UInt8(truncatingIfNeeded: word >> 24))
        storage[offset + 1] = Byte(bitPattern: UInt8(truncatingIfNeeded: word >> 16))
        storage[offset + 2] = Byte(bitPattern: UInt8(truncatingIfNeeded: word >> 8))
        storage[offset + 3] = Byte(bitPattern: UInt8(truncatingIfNeeded: word))
    }

    mutating func store(_ word: UInt64, at offset: Int) {
        store(UInt32(truncatingIfNeeded: word >> 32), at: offset)
        store(UInt32(truncatingIfNeeded: word), at: offset + 4)
    }
}

extension NIST.FIPS.`180`.Digest {

    public var span: Span<Byte> {
        @_lifetime(borrow self)
        borrowing get {
            storage.span.extracting(0..<count)
        }
    }

    public var bytes: [Byte] {
        var result: [Byte] = []
        result.reserveCapacity(count)
        let bytes = span
        for index in bytes.indices {
            result.append(bytes[index])
        }
        return result
    }
}

extension NIST.FIPS.`180`.Digest: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        let left = lhs.span
        let right = rhs.span
        guard left.count == right.count else { return false }
        var difference: Swift.UInt8 = 0
        for index in left.indices {
            difference |= left[index].bitPattern ^ right[index].bitPattern
        }
        return difference == 0
    }
}

extension NIST.FIPS.`180`.Digest: Hashable {
    public func hash(into hasher: inout Swift.Hasher) {
        hasher.combine(count)
        let bytes = span
        for index in bytes.indices {
            hasher.combine(bytes[index].bitPattern)
        }
    }
}

extension NIST.FIPS.`180`.Digest {

    public static let lengths: Swift::Set<Int> = Swift::Set(Length.allCases.map { $0.count })

    public var hex: String {
        var digits = InlineArray<128, UInt8>(repeating: 0)
        let bytes = span
        for index in bytes.indices {
            let byte = bytes[index].bitPattern
            let place = (index & 63) * 2
            digits[place] = Self.digit(byte >> 4)
            digits[place + 1] = Self.digit(byte & 0x0f)
        }
        let length = bytes.count * 2
        return digits.span.withUnsafeBufferPointer { digits in
            unsafe String(decoding: digits.prefix(length), as: UTF8.self)
        }
    }

    public init?(hex: String) {
        let utf8 = hex.utf8
        guard utf8.count % 2 == 0, let length = Length(count: utf8.count / 2) else { return nil }
        var digest = Self(length: length)
        var index = 0
        var high: UInt8?
        for unit in utf8 {
            guard let value = Self.value(unit) else { return nil }
            if let first = high {
                digest.storage[index & 63] = Byte(bitPattern: first << 4 | value)
                index &+= 1
                high = nil
            } else {
                high = value
            }
        }
        self = digest
    }

    private static func digit(_ value: UInt8) -> UInt8 {
        value < 10 ? 0x30 &+ value : 0x61 &+ (value &- 10)
    }

    private static func value(_ unit: UInt8) -> UInt8? {
        switch unit {
        case 0x30...0x39: unit &- 0x30
        case 0x61...0x66: unit &- 0x61 &+ 10
        default: nil
        }
    }
}

#if !hasFeature(Embedded)
    extension NIST.FIPS.`180`.Digest: Codable {

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let text = try container.decode(String.self)
            guard let digest = Self(hex: text) else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "not a FIPS 180-4 digest: \(text)")
            }
            self = digest
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(hex)
        }
    }
#endif
