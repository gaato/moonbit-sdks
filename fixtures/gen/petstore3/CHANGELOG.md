# Changelog

## [Unreleased]

### Changed

- **`Petstore3::call` takes a decoder that does not raise.** A `raise?` decoder makes MoonBit 1.0.0-rc3 fail to link the wasm library. Generated decoders already fit. Migration: return `Err(@client.ResponseFailure)` from a custom decoder instead of raising.
- **Generate against mttp_core 0.3.0.** Mark credentials for redirect stripping and curl redaction and return a validation failure for invalid headers.
