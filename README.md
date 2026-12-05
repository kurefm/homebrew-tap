# Kurefm Tap

## How do I install these formulae?

`brew install kurefm/tap/<formula>`

Or `brew tap kurefm/tap` and then `brew install <formula>`.

## Available formulae

- [REA](https://github.com/morluto/rea): `brew install kurefm/tap/rea`
- [Ghidra 12.1](https://github.com/NationalSecurityAgency/ghidra): `brew install kurefm/tap/ghidra@12.1`
- [jadx-headless-mcp](https://github.com/1013503897/jadx-headless-mcp): `brew install kurefm/tap/jadx-headless-mcp`
- [WPS 365 CLI](https://github.com/wps365-open/cli): `brew install kurefm/tap/wps365-cli`
- [NeMo-Speech.cpp](https://github.com/NVIDIA/NeMo-Speech.cpp): `brew install kurefm/tap/nemo-speech`
- [CPA Usage Keeper](https://github.com/Willxup/cpa-usage-keeper): `brew install kurefm/tap/cpa-usage-keeper`

Installing REA 7.0.0 also installs Homebrew's `ghidra` and this tap's
`jadx-headless-mcp`. REA accepts Ghidra 12.2 as a compatible build.

```sh
brew install kurefm/tap/rea
```

The `rea` and `rea-agents` launchers set `GHIDRA_INSTALL_DIR`, `REA_JADX_MCP_JAR`
and `JAVA_HOME` to the installed backends and JDK 25 by default. Existing
environment values take precedence.

REA 7.0.0 requires Node.js `^22.23.4 || ^24.22.1 || >=26.12.1`.

`ghidra@12.1` provides Ghidra 12.1.4 and is keg-only, so it can coexist with
the current `ghidra` formula. Homebrew uses this tap's bottles when a matching
published bottle is configured; otherwise it builds from source. Use
`brew install --build-from-source kurefm/tap/ghidra@12.1` to compile explicitly.

## WPS 365 CLI

```sh
brew install kurefm/tap/wps365-cli
```

Installs the official prebuilt binary for macOS or Linux on ARM64 or x86_64,
with SHA-256 verification. Use `brew upgrade kurefm/tap/wps365-cli` for updates.

## NeMo-Speech.cpp

```sh
brew install kurefm/tap/nemo-speech
nemo-speech model list
nemo-speech transcribe /path/to/audio.wav
```

Installs the official 0.3.0 CLI with its bundled libraries and resources.
Apple Silicon uses Metal acceleration; Intel macOS and ARM64/x86_64 Linux use
the CPU build. Requires macOS 13.3 or later, or Linux with glibc 2.31 or later.
This formula does not include CUDA or Vulkan builds.

Models are downloaded separately on first use and remain in the user's cache
when the formula is uninstalled. Use `nemo-speech doctor` to inspect available
features and devices, and `brew upgrade kurefm/tap/nemo-speech` for updates.

## CPA Usage Keeper

Install `kurefm/tap/cpa-usage-keeper` on Apple Silicon or Intel macOS. In
`$(brew --prefix)/etc/cpa-usage-keeper.env`, set `CPA_BASE_URL` and
`CPA_MANAGEMENT_KEY`. Set `LOGIN_PASSWORD` if authentication is enabled (the default).

```sh
brew services start kurefm/tap/cpa-usage-keeper
```

## Building and publishing bottles

Formula pull requests run `brew test-bot` on Apple Silicon macOS 15. The job
builds from source, runs formula tests, and uploads a `bottles` artifact.
Intel macOS and Linux continue to build from source.
macOS 15 bottles do not cover macOS 14; systems without a compatible bottle
continue to build from source.

Once the workflows are on `main`, open a formula pull request and wait for
the build job to pass. Run **Actions → brew pr-pull → Run workflow**, select
the pull request's branch, and provide its number and reviewed full head commit
SHA. The workflow
publishes bottles to this repository's GitHub Releases, updates the formula's
standard `bottle do` block, records build provenance, and pushes the bottle
commit back to the pull request branch. Review the bottle changes and merge
the pull request manually. Until that first publication and merge,
`ghidra@12.1` builds from source.

## XieZuo

```sh
brew install --cask kurefm/tap/xiezuo
```

After installation, the cask removes pending updates from
`~/Library/Application Support/xiezuo/update` and locks the empty directory with
`chflags uchg` for the installing user. This blocks the macOS updater staging
flow checked in XieZuo 5.55.0 without modifying the signed app bundle. Update
checks, downloads and prompts may still occur; future versions may use another
update path. Quit XieZuo before installing or reinstalling the cask.

Use `brew upgrade --cask kurefm/tap/xiezuo` for updates. For an existing install,
run `brew reinstall --cask kurefm/tap/xiezuo` to apply the lock.
Uninstalling the cask unlocks the directory so that `--zap` can remove it.
To enable in-app updates manually:

```sh
chflags nouchg "$HOME/Library/Application Support/xiezuo/update"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
