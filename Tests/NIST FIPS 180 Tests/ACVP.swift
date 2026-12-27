import Testing

enum ACVP {

    static let repository = "https://github.com/usnistgov/ACVP-Server"
    static let commit = "3adf0837732eab0f801b387692b2db2166687208"
    static let licence = "the notice of NIST, the source, with a copy in Fixtures/ACVP LICENSE"

    struct Message: Sendable, CustomTestStringConvertible {
        let id: Int
        let length: Int
        let message: String
        let digest: String

        var isWholeBytes: Bool { length.isMultiple(of: 8) }

        var testDescription: String { "\(id): \(length) bits" }
    }

    struct Chain: Sendable {
        enum Version: Sendable {
            case standard
            case alternate
        }

        let id: Int
        let version: Version
        let seed: String
        let digests: [String]
    }

    struct Long: Sendable, CustomTestStringConvertible {
        let id: Int
        let content: String
        let contentLength: Int
        let fullLength: Int
        let digest: String

        var testDescription: String { "\(id): \(fullLength) bits" }
    }
}
