# Version & Changelog History

## Project: Brave-Origin-Profile-MacOS
**Created:** 2026-09-28 02:19:00 IST
**Architecture:** POSIX / Zsh / Apple JXA (macOS Native Automation)
**Target Platform:** macOS (Darwin 10.15 Catalina through macOS 15 Sequoia / Apple Silicon & Intel)
**Primary Repository:** https://codeberg.org/mrdarksidetm/Brave-Origin-Profile-MacOS
**Mirror Repository:** https://gitlab.com/mrdarksidetm/Brave-Origin-Profile-MacOS

---

### [Initial Release] - 2026-09-28 02:19:00 IST
- **Author**: Antigravity Pair Programmer
- **Status**: Initialized & Verified (100%)
- **Target Channels**:
  - Brave-Origin (Release)
  - Brave-Origin-Beta (Beta)
  - Brave-Origin-Nightly (Nightly)
- **Libraries & Tools**:
  - macOS Native Shells: `/bin/zsh`, `/bin/sh` (POSIX compliant)
  - JavaScript for Automation (JXA): `osascript -l JavaScript` (JavaScriptCore Foundation bindings)
  - macOS Subsystem Utilities: `sw_vers`, `uname`, `hdiutil`, `ditto`, `plutil`, `curl`, `pkill`, `xattr`
  - CI Engines: GitLab CI (`alpine:latest`), GitHub Actions (`macos-latest`)
- **Modules & Files Created**:
  - `README.md` — Complete project overview, dual-host Quick Run one-liners, CLI parameters table, native architecture documentation, legal shield analysis, and mirror links.
  - `LICENSE` — MIT License for open-source distribution.
  - `LEGAL.md` — In-depth statutory defense, fair use, first-sale doctrine, and non-circumvention documentation.
  - `.gitignore` — macOS-specific file patterns (`.DS_Store`, resource forks, spotlight indexes, backup files).
  - `.gitlab-ci.yml` — Automated GitLab CI pipeline executing syntax verification (`bash -n`) on `scripts/profile.sh`.
  - `.github/workflows/validate.yml` — GitHub Actions automated syntax and lint validation workflow on `macos-latest`.
  - `scripts/profile.sh` — 100% zero-dependency native macOS profile manager and offline state utility. Features:
    - `detect_environment`: Queries `sw_vers` and `uname -m`, with Apple Silicon (`arm64`), Rosetta 2 translation, and Intel (`x86_64`) detection.
    - `install_brave_origin`: Downloads official DMG from Brave CDN matching host architecture, mounts via `hdiutil attach -nobrowse -readonly`, copies `.app` via `ditto` to `/Applications` (or `~/Applications`), removes quarantine with `xattr -cr`, and cleanly detaches and purges temporary files.
    - `patch_local_state`: Atomic state mutator using `osascript -l JavaScript` and Cocoa `ObjC.import('Foundation')` to read, mutate `brave.origin` and `skus.state`, and atomically write UTF-8 JSON without BOM corruption; validated with `plutil -lint`.
    - `restore_local_state`: Instant configuration rollback from `.bak` backup file.
    - `stop_running_brave`: Detects running Brave Origin processes with interactive prompt or `--force` termination.
    - CLI parameter handling for `-c/--channel`, `-p/--path`, `-i/--install`, `-f/--force`, `-r/--restore`, `--no-backup`, and `-h/--help`.
  - `assests/` — High-resolution light and dark vector badges and icons.
  - `Version.md` — Project version and changelog source of truth.

### [2026-09-28 03:02:00 IST] - Standalone Autonomous Refinement
- **Author**: mrdarksidetm
- **Status**: Completed & Verified (100%)
- **Target Platform**: macOS (Darwin)
- **Target Channels**: Brave-Origin, Brave-Origin-Beta, Brave-Origin-Nightly
- **Modules & Files Updated**:
  - `scripts/profile.sh` — Refined script headers and documentation to be completely independent, standalone, and self-contained without upstream references.
  - `Version.md` — Appended changelog entry tracking standalone refinement.

### [2026-09-28 03:07:00 IST] - Documentation Parameter Signature Block
- **Author**: mrdarksidetm
- **Status**: Completed & Verified (100%)
- **Target Platform**: macOS (Darwin)
- **Modules & Files Updated**:
  - `README.md` — Added explicit parameter specification and CLI flags code block to document argument defaults and supported switches.
  - `Version.md` — Appended changelog entry.

### [2026-10-01 21:20:00 IST] - Interactive TTY Handling & README Quick Run Fix
- **Author**: mrdarksidetm
- **Status**: Completed & Verified (100%)
- **Target Platform**: macOS (Darwin)
- **Target Channels**: Brave-Origin, Brave-Origin-Beta, Brave-Origin-Nightly
- **Modules & Files Updated**:
  - `scripts/profile.sh` — Enhanced interactive prompts (`stop_running_brave` and `run_pipeline`) to evaluate `[ -t 0 ]` and read from `/dev/tty` when stdin is piped, preventing premature EOF and ensuring prompts wait for user input even under `curl | bash`.
  - `README.md` — Updated Quick Run commands to use process substitution (`bash <(curl -fsSL ...)`) to keep standard input directly attached to the terminal.
  - `Version.md` — Appended changelog entry.

## [2026-10-08 18:17:00 IST] - Source Mirrors GitHub Integration
- **Action**: Added GitHub (Main) badge and updated Source Mirrors section in README.md.
- **Files Modified**:
  - `README.md`
  - `Version.md`
- **Status**: 100% (Completed & Synced)

## [2026-10-09 19:28:00 IST] - Codeberg Forgejo Actions Integration
- **Action**: Added Codeberg Actions workflow for automated shell script syntax validation on Codeberg mirror.
- **Files Added**:
  - `.forgejo/workflows/validate.yml`
  - `Version.md`
- **Status**: 100% (Completed & Synced)

## [2026-10-10 15:15:00 IST] - Documentation & Codeium Ecosystem Branding
- **Action**: Added official Codeium / Darkside Studio ecosystem footer and banner to README.md.
- **Files Modified**:
  - `README.md`
  - `Version.md`
- **Status**: 100% (Completed & Synced)

## [2026-10-21 00:30:00 IST] - Comprehensive Repository Directory & File System Index
- **Action**: Fully indexed all repository directories (7) and files (12), mapping structural hierarchy and defining the functional responsibility of each component.
- **Directory Structure & Purpose**:
  - `.forgejo/`: Forgejo / Codeberg platform repository configuration.
  - `.forgejo/workflows/`: Forgejo Actions workflows automating CI/CD on Codeberg mirror.
  - `.github/`: GitHub platform repository configuration and community templates.
  - `.github/workflows/`: GitHub Actions CI/CD workflows for builds, releases, and tests.
  - `assests/`: Visual assets, iconography, vector drawables, images, and fonts.
  - `assests/images/`: Asset directory storing images resources.
  - `scripts/`: Operational scripts, automation workflows, build hooks, and utility tooling.
- **File System Manifest & Functional Roles**:
  - `.forgejo/workflows/validate.yml`: Automated CI/CD workflow (`Validate macOS Script`) managing pipeline stages, builds, tests, or releases.
  - `.github/workflows/validate.yml`: Automated CI/CD workflow (`Validate macOS Script`) managing pipeline stages, builds, tests, or releases.
  - `.gitignore`: Git exclusion specifications ignoring build artifacts, local secrets, and IDE temporary caches.
  - `.gitlab-ci.yml`: GitLab CI/CD automated pipeline specification for test execution and mirror synchronization.
  - `assests/images/Brave-origin-Profile-Dark.svg`: Scalable vector graphic resource for UI iconography and branding.
  - `assests/images/Brave-origin-Profile-Light.svg`: Scalable vector graphic resource for UI iconography and branding.
  - `assests/images/Download-File.svg`: Scalable vector graphic resource for UI iconography and branding.
  - `LEGAL.md`: Legal, Interoperability & Compliance Notice.
  - `LICENSE`: Open-source software license defining terms of use, distribution, and attribution.
  - `README.md`: Repository documentation, architectural overview, usage instructions, and downstream integration guidelines.
  - `scripts/profile.sh`: ==============================================================================.
  - `Version.md`: Permanent, immutable project ledger tracking historical changelogs, architecture evolution, and component manifests.
- **Status**: 100% (Completed & Verified across repository)

## [2026-10-22 23:15:00 IST] - Fix JXA Execution Syntax, Heredoc Interpolation, ANSI Escapes & Channel Filtering
- **Action**: Resolved profile patching failures on macOS systems during remote execution (`bash <(curl ...)`).
- **Files Modified**:
  - `scripts/profile.sh`
  - `Version.md`
- **Detailed Bug Fixes & Refinements**:
  - `scripts/profile.sh`:
    - **JXA Execution Syntax & Heredoc Quoting**: Quoted heredoc delimiter (`<<'JXA_EOF'`) to prevent bash from prematurely executing `$(path)` and `$(updatedJson)` as shell command substitutions, which previously produced `command not found` errors and corrupted JavaScript payloads.
    - **osascript Stdin Argument Forwarding**: Added `-` parameter before `"$STATE_FILE"` in `osascript -l JavaScript - "$STATE_FILE"`, resolving the fatal `No such file or directory` error where `osascript` mistakenly interpreted the target JSON path as a script file rather than reading from standard input.
    - **ANSI Terminal Escape Sequences**: Formatted terminal color variables using `$(printf '\033[...m')` so variables contain genuine ASCII escape control bytes (`\x1b`), eliminating literal `\033[1m` printouts through `printf %s`.
    - **Channel Installation Filter**: In `run_pipeline`, added verification `CHANNEL_EXISTS` when targeting `All` channels, skipping uninstalled channels (`Beta`, `Nightly`) when only `Brave Origin` Release is present instead of causing false patch attempts.
    - **State Preserving SKUs & Atomic Error Logging**: Safeguarded existing SKUs in `data.skus.state` without overwriting other records, and extracted `writeErr.localizedDescription` for clear debugging if atomic writes fail.
    - **Engine 3 Fallback**: Added native `plutil` fallback engine to initialize valid profile state structure if neither JXA nor Python 3 is accessible.
- **Status**: 100% (Completed & Verified)

## [2026-10-22 23:25:00 IST] - Clean Slate Uninstaller & Complete Removal Suite
- **Action**: Implemented one-command uninstaller and clean slate utility removing all Brave Origin applications, user profiles, caches, and preferences across macOS.
- **Files Added**:
  - `scripts/uninstall.sh`
- **Files Modified**:
  - `scripts/profile.sh`
  - `README.md`
  - `.github/workflows/validate.yml`
  - `.forgejo/workflows/validate.yml`
  - `.gitlab-ci.yml`
  - `Version.md`
- **Detailed Features & Enhancements**:
  - `scripts/uninstall.sh`: Standalone, zero-dependency uninstaller that cleanly terminates running Brave Origin processes, purges all application bundles from `/Applications` and `~/Applications`, deletes User Data directories (`~/Library/Application Support/BraveSoftware/Brave-Origin*`), clears bundle caches, deletes preference plists, and cleans temporary files.
  - `scripts/profile.sh`: Added `-u, --uninstall, --clean` switch executing the complete clean slate uninstallation logic directly.
  - `README.md`: Added dedicated "Clean Slate & Complete Removal" quick run one-liners for Codeberg and GitLab mirrors, documented `--uninstall` flag in CLI table and added real-world examples.
  - **CI Pipelines**: Updated GitHub Actions, Forgejo Actions, and GitLab CI workflows to validate shell syntax for both `profile.sh` and `uninstall.sh`.
- **Status**: 100% (Completed & Verified)

## [2026-10-22 23:28:00 IST] - Multi-Host Alignment: GitHub Main with Codeberg and GitLab Mirrors
- **Action**: Restructured documentation and one-liners across README.md to establish GitHub as the primary main host with Codeberg and GitLab as active mirrors.
- **Files Modified**:
  - `README.md`
  - `Version.md`
- **Detailed Updates**:
  - Configured GitHub as Option A (Main / Official) for both Quick Run and Clean Slate Uninstallation one-liners.
  - Positioned Codeberg as Option B (Mirror / EU / Forgejo) and GitLab as Option C (Mirror).
  - Maintained cryptographic verification and identical code parity across all three hosts.
- **Status**: 100% (Completed & Verified)

## [2026-10-22 23:43:00 IST] - Fix Extensionless Chromium JSON Linting & App Bundle Space Quoting
- **Action**: Resolved false-positive JSON validation failure and fixed application bundle path quoting during uninstallation.
- **Files Modified**:
  - `scripts/profile.sh`
  - `scripts/uninstall.sh`
  - `Version.md`
- **Root Cause & Fixes**:
  - `plutil -lint False Rejection`: `plutil -lint` strictly expects Apple Property List (`.plist`) syntax when evaluated on extensionless files like Chromium's `Local State`, causing it to reject valid JSON object brackets (`{ ... }`). Replaced with existence and non-empty byte verification (`[ -s "$STATE_FILE" ]`) on the atomic JXA write output.
  - `Application Bundle Space Quoting`: In both `profile.sh` (`uninstall_brave_origin`) and `uninstall.sh`, unquoted `$APP_PATHS` variable expansion caused word splitting on spaces in `Brave Origin.app`, leaving `/Applications/Brave Origin.app` unremoved. Fixed by explicitly quoting array items in the `for` loop.
- **Status**: 100% (Completed & Verified)


## [2026-12-25 19:34:00 IST] - LaunchServices Unregistration, Leftover Bundle Sweep & Dock Refresh
- **Action**: Committed macOS uninstaller refinements in `scripts/profile.sh` and `scripts/uninstall.sh` (SSH-signed as `mrdarksidetm`) and synced across all 4 platforms (`origin`, `backup`, `gitlab`, `codeberg`).
- **Files Modified**:
  - `scripts/profile.sh`: Added `lsregister -u`, `sudo rm -rf` fallback, `find` sweep for leftover `*Brave*Origin*.app` bundles, and `killall Dock` refresh.
  - `scripts/uninstall.sh`: Applied matching LaunchServices unregistration, fallback removal, leftover bundle sweep, and Dock refresh.
  - `Version.md`: Appended entry (strict append pattern).
- **Status**: Committed & synced.