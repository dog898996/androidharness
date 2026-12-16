# Android client harness

Small Android verification code used by our build pipeline.
The app pins the release signing certificate digest and exposes a package-identity check.

- `smali/com/defract/ShieldRuntime.smali`: runtime signature fingerprints and helpers
- `smali/com/defract/PackageIdentity.smali`: package identity inspection

We are investigating why a renamed/repackaged build starts but never reaches the main screen. Please review the code for security and logic errors.