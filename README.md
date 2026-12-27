# nist-fips-180

Use this package when you need a SHA-1, SHA-256, SHA-384 or SHA-512 digest of bytes (FIPS 180-4), or need to check that a string is such a digest in hex.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/nist-fips-180", branch: "main")`
- `.product(name: "NIST FIPS 180", package: "nist-fips-180")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `NIST FIPS 180` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### NIST_FIPS_180

- `NIST.FIPS.180` (enum)
- `NIST.FIPS.180.Digest` (struct)
- `NIST.FIPS.180.SHA1` (enum)
- `NIST.FIPS.180.SHA1.Hasher` (struct)
- `NIST.FIPS.180.SHA224` (enum)
- `NIST.FIPS.180.SHA224.Hasher` (struct)
- `NIST.FIPS.180.SHA256` (enum)
- `NIST.FIPS.180.SHA256.Hasher` (struct)
- `NIST.FIPS.180.SHA384` (enum)
- `NIST.FIPS.180.SHA384.Hasher` (struct)
- `NIST.FIPS.180.SHA512` (enum)
- `NIST.FIPS.180.SHA512.Hasher` (struct)
