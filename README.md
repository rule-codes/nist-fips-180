# nist-fips-180-4

Use this package when you need a SHA-1, SHA-256, SHA-384 or SHA-512 digest of bytes, or need to check that a string is such a digest in hex. Start from `` NIST.FIPS.`180`.`4`.SHA256 ``, or `` NIST.FIPS.`180`.`4`.SHA1 ``, `` NIST.FIPS.`180`.`4`.SHA384 `` or `` NIST.FIPS.`180`.`4`.SHA512 ``, and work with the `` NIST.FIPS.`180`.`4`.Digest `` they return. The hash functions are written here in Swift, with no cryptography library under them. The `FIPS 180-4 Digest` product holds only the digest value and its hex form, so code that stores or compares digests can depend on it alone. SHA-224, SHA-512/224 and SHA-512/256 are not provided.

## Laws

- Each `digest(_:)` gives the digest FIPS 180-4 defines for its function. The tests check the standard's example vectors and, for every message length around a padding boundary, digests computed independently.
- `` NIST.FIPS.`180`.`4`.SHA256.Hasher `` digests a message fed a piece at a time, each piece read where it lies: the pieces of a message give the digest that `` NIST.FIPS.`180`.`4`.SHA256.digest(_:) `` gives of the whole.
- `` NIST.FIPS.`180`.`4`.Digest.hex `` is lowercase, two characters per byte.
- `` NIST.FIPS.`180`.`4`.Digest.init(hex:) `` accepts only lowercase hex of a byte length that a FIPS 180-4 function produces (20, 28, 32, 48 or 64, as `lengths` lists), and returns nil for anything else, including uppercase. For a digest of such a length it is the exact inverse of `hex`. A digest encodes and decodes as that hex string.
- A `` NIST.FIPS.`180`.`4`.Digest `` does not record which function made it, and `init(bytes:)` does not check the length. To check that a string is a digest of one function, use that function's check, such as `` NIST.FIPS.`180`.`4`.SHA256.isDigestHex(_:) ``, which requires that function's exact width.
