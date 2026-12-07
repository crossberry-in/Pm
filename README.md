# PM — C++ Package Manager

PM is a lightweight C++ frontend for Termux's official `pkg` and Debian/Ubuntu APT. It delegates downloads, repository metadata and dependency resolution to the underlying package manager.

## Quick install

### Debian / Ubuntu Linux

The installer detects the Debian architecture and downloads the matching `.deb` package (AMD64 or ARM64), verifies its SHA-256 checksum, and installs it:

```sh
curl -fsSL https://raw.githubusercontent.com/crossberry-in/Pm/main/install.sh | bash
```

Or install a release package manually:

- AMD64: `pm_<version>_amd64.deb`
- ARM64: `pm_<version>_arm64.deb`

Use `sudo apt install ./pm_<version>_<architecture>.deb`. The architecture in the filename must match `dpkg --print-architecture`.

### Termux (Android)

The same installer detects Termux, installs the Clang compiler if needed, builds PM for the device, and installs it into `$PREFIX/bin`:

```sh
curl -fsSL https://raw.githubusercontent.com/crossberry-in/Pm/main/install.sh | bash
```

## Supported targets

| Platform | Architecture | Installation |
|---|---|---|
| Ubuntu / Debian | AMD64 (x86_64) | Native `.deb` |
| Ubuntu / Debian | ARM64 (aarch64) | Native `.deb` |
| Termux / Android | Device-supported Clang target | Build from source |

Other Linux distributions, macOS, and Windows do not yet have native installers. Build support for additional platforms can be added separately.

## Build from source

```sh
g++ -std=c++17 -O2 -Wall -Wextra -s src/pm.cpp -o pm
./pm --version
```

## Commands

| Command | Purpose |
|---|---|
| `pm install tree` | Install a package |
| `pm remove tree` | Remove a package |
| `pm search tree` | Search repositories |
| `pm info tree` | Show package metadata and installed paths |
| `pm list` | List installed packages |
| `pm version` | Show version |

## Termux manual build

```sh
pkg install clang
clang++ -std=c++17 -O2 src/pm.cpp -o pm
install -Dm755 pm "$PREFIX/bin/pm"
pm install tree
```

## Release automation

Pushing a tag such as `v0.2.1` builds separate AMD64 and ARM64 Debian packages and uploads the `.deb` files plus SHA-256 checksums to the GitHub Release. CI uses native architecture runners and a C++ compiler; Mozhi is not required.
