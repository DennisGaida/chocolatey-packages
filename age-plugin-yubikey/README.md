# [age-plugin-yubikey](https://chocolatey.org/packages/age-plugin-yubikey)

YubiKey plugin for [age](https://age-encryption.org/) clients. It lets you generate and use age identities stored in the PIV application of a YubiKey, so private keys never leave the hardware token.

## Features

- Generate age identities on a YubiKey (PIV slots) with configurable PIN and touch policies
- Encrypt to and decrypt with YubiKey-backed recipients from any age client that supports plugins
- Works with `age` and `rage`

## Notes

- Requires an `age` client (e.g. `choco install age.portable`) and a YubiKey with the PIV application.
- Run `age-plugin-yubikey --help` after installation to get started.

**NOTE**: This is an automatically updated package. If you find it is out of date by more than a week, please contact the maintainer(s) and let them know the package is no longer updating correctly.
