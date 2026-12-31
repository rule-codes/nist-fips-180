import Byte
import NIST_FIPS_180
import Testing

@Suite
struct `NIST.FIPS.180.Tail Tests` {

    struct Vector: Sendable, CustomTestStringConvertible {
        let whole: Int
        let count: NIST.FIPS.`180`.Tail.Count
        let digest: String

        var bytes: [Byte] { Array(repeating: Byte(bitPattern: 0x61), count: whole) }

        var tail: NIST.FIPS.`180`.Tail { NIST.FIPS.`180`.Tail(leading: count, of: Byte(bitPattern: 0xa7)) }

        var testDescription: String { "\(whole) bytes and \(count.rawValue) bits" }
    }

    static let sha1: [Vector] = [
        Vector(whole: 0, count: .one, digest: "59c4526aa2cc59f9a5f56b5579ba7108e7ccb61a"),
        Vector(whole: 0, count: .two, digest: "6e42fb84067cff056c43a49e484997af23190879"),
        Vector(whole: 0, count: .three, digest: "4b34059899d74dafee6335cafdc44a9eefb154be"),
        Vector(whole: 0, count: .four, digest: "86e152c142db1256fc1ef004adeb7b935741d94d"),
        Vector(whole: 0, count: .five, digest: "6b400c4c6d089a702e9ee0927d1fd50e291c507c"),
        Vector(whole: 0, count: .six, digest: "4ffee85e5fa3893cfe61f8862fb48f890fd628d5"),
        Vector(whole: 0, count: .seven, digest: "a1e4d6976518267a71c31ebb3e3cb909612b690d"),
        Vector(whole: 3, count: .four, digest: "687b2b43f44c9cad4777a9d73372fc5c56ba3468"),
        Vector(whole: 55, count: .seven, digest: "3b0bce9e747067fff89588f8cdb913d6b7dd66c2"),
        Vector(whole: 56, count: .one, digest: "a728aa56bfeb09752ee39baeec23e1c5e3718de5"),
        Vector(whole: 63, count: .seven, digest: "8e36e1685eae6513b6eb5a6ea275ca050f128b69"),
        Vector(whole: 64, count: .three, digest: "d7d97dfc500bce72776f9e464da2cf3814060647"),
        Vector(whole: 1000, count: .six, digest: "c3719e9e735b558ef6bb535ccc01a7703c270e59"),
    ]

    static let sha224: [Vector] = [
        Vector(
            whole: 0,
            count: .one,
            digest: "0d05096bca2a4a77a2b47a05a59618d01174b37892376135c1b6e957"
        ),
        Vector(
            whole: 0,
            count: .two,
            digest: "ef9c947a47bb9311a0f2b8939cfc12090554868b3b64d8f71e6442f3"
        ),
        Vector(
            whole: 0,
            count: .three,
            digest: "0dab2ee5972a83cec1c0876c094b15ab0668bf8172f7daa06707f6f5"
        ),
        Vector(
            whole: 0,
            count: .four,
            digest: "89a104bdb66384f121a1b5517d372931dbd4382678d81c47482eff65"
        ),
        Vector(
            whole: 0,
            count: .five,
            digest: "3e2f27de5f0ef44bc7612ddead8b426e277ecdcc4a9f266c17222231"
        ),
        Vector(
            whole: 0,
            count: .six,
            digest: "e3402c72c584a617e5becd3495e7f6d16d9dee41ba1aec370b900096"
        ),
        Vector(
            whole: 0,
            count: .seven,
            digest: "beacebdbae8828daefc4ab5bf5a436181d3909095d967f30b7c9ad16"
        ),
        Vector(
            whole: 3,
            count: .four,
            digest: "bdf6f4618a8666d540efe57d92d47930eee6901b56545a32c0b80950"
        ),
        Vector(
            whole: 55,
            count: .seven,
            digest: "3c35277ddd1a29d98118c6c4e1795467f661dc18bfa9c9ca04309da8"
        ),
        Vector(
            whole: 56,
            count: .one,
            digest: "0c69c3186286573d143b559c2589f9b2131e8cb8ff2b310ae2f19c41"
        ),
        Vector(
            whole: 63,
            count: .seven,
            digest: "2aa9f8e1e0cc6005ff8a236656e90ecd67dd9a59fb4c5646c6da2e99"
        ),
        Vector(
            whole: 64,
            count: .three,
            digest: "c8a74baf13db596b9b634882a30ff00b51f049659262d589715ba03f"
        ),
        Vector(
            whole: 1000,
            count: .six,
            digest: "6000c3d750da1faf665edef7f1ba56774fe94122423a6c7d2ee9a1b0"
        ),
    ]

    static let sha256: [Vector] = [
        Vector(
            whole: 0,
            count: .one,
            digest: "b9debf7d52f36e6468a54817c1fa071166c3a63d384850e1575b42f702dc5aa1"
        ),
        Vector(
            whole: 0,
            count: .two,
            digest: "18f331f626210ff9bad6995d8cff6e891adba50eb2fdbddcaa921221cdc333ae"
        ),
        Vector(
            whole: 0,
            count: .three,
            digest: "36c2b2165533d184079d0431fdfa588021eff5cb79a6a6ad82d7d0377c81928b"
        ),
        Vector(
            whole: 0,
            count: .four,
            digest: "bee2b944719ddfb177bb3f4a06a91127f2a85b18cedb7ec52067c5c35490c9ae"
        ),
        Vector(
            whole: 0,
            count: .five,
            digest: "3038f8528f50a2f3e8803620336de1156b045ee9a1ee2a2123cbaeb6bcd3026d"
        ),
        Vector(
            whole: 0,
            count: .six,
            digest: "b75f99aab60f2209acd57daa11593e2bbc3fae6932e086753f20eb6be999d862"
        ),
        Vector(
            whole: 0,
            count: .seven,
            digest: "070a330550308721d45eb2c693a53280f4632a1fb791bd752396fc5a7e6e3392"
        ),
        Vector(
            whole: 3,
            count: .four,
            digest: "c5a08909ea259e10d81ab43a6b57986c697f25b47dcbefa3f94d4de4214a1d56"
        ),
        Vector(
            whole: 55,
            count: .seven,
            digest: "230b9d0ef6abd6c16e7db622e88b4bf3c9967220a45609327507eb8494f659a4"
        ),
        Vector(
            whole: 56,
            count: .one,
            digest: "5542226c1c374f9c41507bc327300284a42abd726d4ae6a25b357777903fb8bb"
        ),
        Vector(
            whole: 63,
            count: .seven,
            digest: "22b4b881dc0a9663b0efffcbf5545afbdf15a3459e067c6bc6f609df2946f3a5"
        ),
        Vector(
            whole: 64,
            count: .three,
            digest: "31530cdc690b14342ecc1bb9c78a3d40286bfb27350587c527b316f5adb9c5c8"
        ),
        Vector(
            whole: 1000,
            count: .six,
            digest: "e8cf51114995e8c8ff03bbd73aa89a43f0a4f7e5311082d53eb566d75777a398"
        ),
    ]

    static let sha512: [Vector] = [
        Vector(
            whole: 0,
            count: .one,
            digest: "5f72ee8494a425ba13fc8c48ac0a05cbaae7e932e471e948cb524333745aa432c1851c0c43682b0e67d64626f8f45cf165f6b538a94c63be98224e969e75d7ed"
        ),
        Vector(
            whole: 0,
            count: .two,
            digest: "8be302fc62b330a9ee02378c40debc8a48d2bff04784341278d9c1774a56f319f5e194e3cfc86af9ca296e8038fe5f18824c5dd2f7af4878c6442b2b670e649e"
        ),
        Vector(
            whole: 0,
            count: .three,
            digest: "9ca5a98ea16a99755a7b00a49bb20af6a74535e5359715f5952d0d941bd797405d679918278c120fa37d392b2928e0874735acb41a0640c45855b698091fc698"
        ),
        Vector(
            whole: 0,
            count: .four,
            digest: "4e532b2a78330ebc89cd7e4dbe0f828675cf137b3ef6fcc05dd8259999816502c3a51b228ab4bdb2a8788870a767f43f1ae03f31692a11d9c3b438c3b49f55f4"
        ),
        Vector(
            whole: 0,
            count: .five,
            digest: "d54086da7b81281d51c590c7c4c6d582ea9604c7a919d2cdbf5db64c0716215bde9b49846c9b14e8cd952de5f830bc9a246f9b0652a316e67078b7f5eb29f24a"
        ),
        Vector(
            whole: 0,
            count: .six,
            digest: "d1f3417541c93eb5d78f8eb784a6f8b1ff373dca3a0f53c57b282f502e6fc2957043bd5ec3a9647543b0da9af7f91935da48a5c9cb2a17a3679deec83be2ecae"
        ),
        Vector(
            whole: 0,
            count: .seven,
            digest: "4858bfde5828acbab06712df6425784680aaf6de96d70643bd6f322b9d166fa365fd38e6382fa306a78f0d0b272957e89086a457205aa8d2daeb04187e3a2b57"
        ),
        Vector(
            whole: 3,
            count: .four,
            digest: "2264f403ea305b294b45995dd1fe6e7b60a6716268217d5cbdbcba9d5ac5011ee7c8dc5bdebd942bec6c9d6a006170c3704e61f62dcbbd2a80a41569742d5d0d"
        ),
        Vector(
            whole: 111,
            count: .seven,
            digest: "011d2926a923e806c5c5ba4d8ba1a04c2a8fa34bb08896521fbef422e69f5eeab143810bd8cdd366c248df70f9dc80457463db7e16d15be71ecf1697b8df5447"
        ),
        Vector(
            whole: 112,
            count: .one,
            digest: "77a3173ec2b388acdf8a72a8952126df13fb664f662f8ece563fd1ddd8b86ea23eb01f7a17beb82239d9ed1905a9b52dffbba725ec4bd35afec9bdb14dbdd079"
        ),
        Vector(
            whole: 127,
            count: .seven,
            digest: "9ecad0b44fe2284e89af58c9352e4b6b14beee952e3f2a79a856e95b4844a661ab9e9b765b26f236e358f2638070c4df0cc6b206087e382248830a4cf87cd984"
        ),
        Vector(
            whole: 128,
            count: .three,
            digest: "a4839988a50d26ed9ac90df3c1b3af88ebff3e0d7fa3403ad474970cdce915e566e1f4a5c8a3eee2c0c5b9b74dbcd7f688fd2f4b4eafe745ed9d628eb4875f33"
        ),
        Vector(
            whole: 1000,
            count: .six,
            digest: "7df532db82bd51a30767f192d562e9df9d0d5bffd503e58f7affb5dcd800548963ec08cac07bb3d2d50513f27212e399c6d0bb5dcfbb062989d463da49c9998f"
        ),
    ]

    @Test(arguments: Self.sha1)
    func `SHA-1 hashes a message that ends within a byte`(vector: Vector) {
        var hasher = NIST.FIPS.`180`.SHA1.Hasher()
        hasher.update(vector.bytes)
        #expect(hasher.finalize(appending: vector.tail).hex == vector.digest)
    }

    @Test(arguments: Self.sha224)
    func `SHA-224 hashes a message that ends within a byte`(vector: Vector) {
        var hasher = NIST.FIPS.`180`.SHA224.Hasher()
        hasher.update(vector.bytes)
        #expect(hasher.finalize(appending: vector.tail).hex == vector.digest)
    }

    @Test(arguments: Self.sha256)
    func `SHA-256 hashes a message that ends within a byte`(vector: Vector) {
        var hasher = NIST.FIPS.`180`.SHA256.Hasher()
        hasher.update(vector.bytes)
        #expect(hasher.finalize(appending: vector.tail).hex == vector.digest)
    }

    @Test(arguments: Self.sha512)
    func `SHA-512 hashes a message that ends within a byte`(vector: Vector) {
        var hasher = NIST.FIPS.`180`.SHA512.Hasher()
        hasher.update(vector.bytes)
        #expect(hasher.finalize(appending: vector.tail).hex == vector.digest)
    }

    @Test
    func `SHA-1 gives the digest of NIST's five-bit example`() {
        let tail = NIST.FIPS.`180`.Tail(leading: .five, of: Byte(bitPattern: 0x98))
        let digest = NIST.FIPS.`180`.SHA1.Hasher().finalize(appending: tail)
        #expect(digest.hex == "29826b003b906e660eff4027ce98af3531ac75ba")
    }

    @Test(arguments: NIST.FIPS.`180`.Tail.Count.allCases)
    func `the bits after the count are ignored`(count: NIST.FIPS.`180`.Tail.Count) {
        let rest: UInt8 = 0xff >> count.rawValue
        let cleared = NIST.FIPS.`180`.Tail(leading: count, of: Byte(bitPattern: 0xa7 & ~rest))
        #expect(NIST.FIPS.`180`.Tail(leading: count, of: Byte(bitPattern: 0xa7 | rest)) == cleared)
    }
}
