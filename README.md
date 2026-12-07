# PM — Termux Package Manager

A package-manager front end written in Mozhi (Mz). Package downloads, dependency resolution and installation are delegated to Termux's official `pkg` / APT tools.

## Requirements

- Termux on Android
- Mozhi full-language CLI 3.10.0 (`mz`) with `args`, `run`, `sleep`, and `fs`
- Network access to configured Termux repositories

The experimental Mozhi 3.12 native scalar compiler is not suitable for PM: it does not yet support the filesystem, shell, collections, or import features used here. Use the full-language 3.10 interpreter for running and packaging PM.

## Quick start

```sh
git clone https://github.com/crossberry-in/Pm.git
cd Pm
mz run main.mz setup
pm install tree
```

## Create the installable package

Install the full-language Mozhi CLI (Node.js 22+ required):

```sh
npm install -g @crossberryweb/mozhi@3.10.0
mz --version
mz pkg check
mz pkg zip
```

This creates `pm.mz.pkg.zip`. Install it locally with:

```sh
mz install ./pm.mz.pkg.zip --local
```

The GitHub Actions workflow runs these validation and packaging commands, then attaches `pm.mz.pkg.zip` and its SHA-256 checksum to tagged GitHub Releases.

## Commands

| Command | Purpose |
|---|---|
| `pm setup` | Install launcher and Mz program under `$PREFIX` |
| `pm install tree` | Install using Termux `pkg`, with live log polling |
| `pm info tree` | Show APT metadata and installed file paths |
| `pm search tree` | Search configured Termux repositories |
| `pm remove tree` | Uninstall a package |
| `pm list` | List installed packages |
| `pm help` | Show usage |

Cloud label: **Termux Official Cloud Repository**.

PM is a front end, not a replacement APT implementation. It does not construct package URLs itself or bypass repository metadata.
