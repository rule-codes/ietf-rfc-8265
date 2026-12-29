# ietf-rfc-8265

An independent implementation of IETF RFC 8265. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you prepare a password with the PRECIS OpaqueString profile of RFC 8265 before you hash or compare it.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-8265", branch: "main")`
- `.product(name: "IETF RFC 8265", package: "ietf-rfc-8265")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 8265` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_8265

- `IETF.RFC.8265` (enum)
- `IETF.RFC.8265.Error` (enum)
- `IETF.RFC.8265.OpaqueString` (struct)
