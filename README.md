# PM — Termux Package Manager

A package-manager front end written in Mozhi (Mz). Package downloads, dependency resolution and installation are delegated to Termux's official `pkg` / APT tools.

## Requirements

- Termux on Android
- Mozhi full interpreter CLI (`mz`) with `args`, `run`, `sleep`, and `fs`
- Network access to configured Termux repositories

Use interpreter mode. The experimental numeric-only native compiler mode is not suitable because PM requires filesystem and shell access.

## Quick start

```sh
git clone https://github.com/crossberry-in/Pm.git
cd Pm
mz run main.mz setup
pm install tree
```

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
