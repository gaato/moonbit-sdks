# Changelog

## [Unreleased]

- Scaffold generated API vocabulary.

### Changed

- **`Replicate::call` takes a decoder that does not raise.** A `raise?` decoder makes MoonBit 1.0.0-rc3 fail to link the wasm library. Generated decoders already fit. Migration: return `Err(@client.ResponseFailure)` from a custom decoder instead of raising.
- **Build with MoonBit 0.10.21 and mttp_core 0.3.0.** Invalid explicit header values, including surrounding whitespace, return validation failures before I/O.

### Security

- **Mark bearer credentials on each request.** The mark also enables redirect stripping and curl redaction with a caller-owned Client.
