# PM — C++ Package Manager

PM is a lightweight C++ frontend for Termux's official `pkg` and Debian/Ubuntu APT. It delegates downloads, repository metadata and dependency resolution to the underlying package manager.

## Debian / Ubuntu installation

Download the matching package from [GitHub Releases](https://github.com/crossberry-in/Pm/releases):

- AMD64: `pm_0.2.0_amd64.deb`
- ARM64: `pm_0.2.0_arm64.deb`

Install it with `sudo apt install ./pm_0.2.0_amd64.deb` (use the ARM64 filename on ARM devices).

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

## Termux build

```sh
pkg install clang
clang++ -std=c++17 -O2 src/pm.cpp -o pm
install -Dm755 pm "$PREFIX/bin/pm"
pm install tree
```

## Release automation

Pushing a tag such as `v0.2.0` builds AMD64 and ARM64 Debian packages and uploads the `.deb` files plus SHA-256 checksums to the GitHub Release. CI uses a C++ compiler; Mozhi is not required.
