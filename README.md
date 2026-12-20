# Gurim Store

A Gurim Store is the application catalog for Gurim OS. It lets people find and manage applications and packages from the sources configured on their system.

The source code and the Gurim Store package are licensed under **GPL-3.0-only**. See [LICENSE](LICENSE) and [CHANGELOG.md](CHANGELOG.md).

## Build the Debian package

On Debian, Ubuntu, or Gurim OS, install the package build tools and the runtime dependencies listed in `empacotamento/control`, then run:

```bash
bash empacotar.sh
```

The script writes `dist/gurim-store_0.7.9_all.deb`. The binary is distributed through the signed [Gurim APT repository](https://eritongrnascimento-svg.github.io/gurim-apt/).

## Source layout

- `src/lume-store` — complete application source for the current Gurim Store release.
- `empacotamento/` — package metadata and Debian copyright information.
- `LICENSE` — GPL version 3, only.

The executable keeps the established `lume-store` command name for compatibility; the application and package are named Gurim Store.
