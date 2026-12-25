#!/bin/sh
# ==============================================================================
# Brave Origin Clean Slate & Uninstaller for macOS
#
# Completely uninstalls Brave Origin applications, user profiles, caches,
# preferences, and leftovers across all channels (Release, Beta, Nightly).
# Leaves the system in a clean slate as if it was never installed.
# ==============================================================================

set -e

# --- Terminal Styling ---
if [ -t 1 ]; then
    COLOR_RESET="$(printf '\033[0m')"
    COLOR_GREEN="$(printf '\033[1;32m')"
    COLOR_CYAN="$(printf '\033[1;36m')"
    COLOR_YELLOW="$(printf '\033[1;33m')"
    COLOR_RED="$(printf '\033[1;31m')"
    COLOR_BOLD="$(printf '\033[1m')"
else
    COLOR_RESET=""
    COLOR_GREEN=""
    COLOR_CYAN=""
    COLOR_YELLOW=""
    COLOR_RED=""
    COLOR_BOLD=""
fi

log_info() {
    printf "${COLOR_CYAN}[*]${COLOR_RESET} %s\n" "$1"
}

log_success() {
    printf "${COLOR_GREEN}[+]${COLOR_RESET} %s\n" "$1"
}

log_warn() {
    printf "${COLOR_YELLOW}[!]${COLOR_RESET} %s\n" "$1"
}

log_error() {
    printf "${COLOR_RED}[-]${COLOR_RESET} %s\n" "$1" >&2
}

FORCE_FLAG=0
CHANNEL="All"

show_help() {
    cat <<EOF
Brave Origin Clean Slate & Complete Uninstaller for macOS

Usage:
  ./uninstall.sh [options]

Options:
  -c, --channel <channel>   Target channel: Release, Beta, Nightly, or All (default: All)
  -f, --force               Force removal without interactive confirmation prompt
  -h, --help                Display this help message and exit

Examples:
  ./uninstall.sh
      Prompts for confirmation and deletes all Brave Origin applications and data.

  ./uninstall.sh -f
      Silently removes everything without prompting.
EOF
}

# --- Parse Arguments ---
while [ $# -gt 0 ]; do
    case "$1" in
        -c|--channel)
            CHANNEL="$2"
            shift 2
            ;;
        -f|--force)
            FORCE_FLAG=1
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            log_error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

perform_uninstall() {
    printf "\n"
    printf "${COLOR_BOLD}======================================================${COLOR_RESET}\n"
    printf "${COLOR_BOLD}   Brave Origin Complete Clean Slate (macOS)         ${COLOR_RESET}\n"
    printf "${COLOR_BOLD}======================================================${COLOR_RESET}\n\n"

    # Confirm action unless force flag is active
    if [ $FORCE_FLAG -eq 0 ]; then
        log_warn "This will permanently remove Brave Origin (.app bundles, User Data, profiles, and caches)."
        printf "Are you sure you want to proceed with complete removal? [y/N]: "
        if [ -t 0 ]; then
            read -r confirm
        elif [ -r /dev/tty ]; then
            read -r confirm < /dev/tty 2>/dev/null || confirm=""
        else
            read -r confirm 2>/dev/null || confirm=""
        fi

        case "$confirm" in
            [yY][eE][sS]|[yY])
                log_info "Proceeding with complete uninstallation..."
                ;;
            *)
                log_info "Uninstallation cancelled by user."
                exit 0
                ;;
        esac
    fi

    # 1. Terminate running Brave Origin instances
    PROCESS_NAMES="Brave Origin|Brave Origin Beta|Brave Origin Nightly"
    if pgrep -f "$PROCESS_NAMES" >/dev/null 2>&1; then
        log_info "Terminating running Brave Origin processes..."
        pkill -f "$PROCESS_NAMES" >/dev/null 2>&1 || true
        sleep 1
        if pgrep -f "$PROCESS_NAMES" >/dev/null 2>&1; then
            pkill -9 -f "$PROCESS_NAMES" >/dev/null 2>&1 || true
            sleep 1
        fi
        log_success "Running processes closed."
    fi

    # Determine channel targets
    CHANNELS=""
    case "$CHANNEL" in
        Release)
            CHANNELS="Brave-Origin"
            ;;
        Beta)
            CHANNELS="Brave-Origin-Beta"
            ;;
        Nightly)
            CHANNELS="Brave-Origin-Nightly"
            ;;
        All)
            CHANNELS="Brave-Origin Brave-Origin-Beta Brave-Origin-Nightly"
            ;;
        *)
            log_error "Invalid channel: $CHANNEL. Must be Release, Beta, Nightly, or All."
            exit 1
            ;;
    esac

    # 2. Remove Application Bundles
    log_info "Removing application bundles..."
    for ch in $CHANNELS; do
        CH_NAME="$(echo "$ch" | sed 's/-/ /g')"
        for app in "/Applications/$ch.app" "/Applications/$CH_NAME.app" "$HOME/Applications/$ch.app" "$HOME/Applications/$CH_NAME.app"; do
            if [ -d "$app" ]; then
                /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$app" 2>/dev/null || true
                rm -rf "$app"
                if [ -d "$app" ]; then
                    sudo rm -rf "$app" 2>/dev/null || true
                fi
                log_success "Removed application bundle: $app"
            fi
        done
    done

    # Catch any remaining variations of Brave Origin bundles in Applications folders
    find /Applications "$HOME/Applications" -maxdepth 2 -name "*Brave*Origin*.app" 2>/dev/null | while read -r leftover_app; do
        if [ -n "$leftover_app" ] && [ -d "$leftover_app" ]; then
            /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$leftover_app" 2>/dev/null || true
            rm -rf "$leftover_app" 2>/dev/null || true
            log_success "Removed application bundle: $leftover_app"
        fi
    done

    # 3. Remove Application Support & User Data
    log_info "Removing User Data and Application Support directories..."
    for ch in $CHANNELS; do
        SUPPORT_DIR="$HOME/Library/Application Support/BraveSoftware/$ch"
        if [ -d "$SUPPORT_DIR" ]; then
            rm -rf "$SUPPORT_DIR"
            log_success "Removed profile data: $SUPPORT_DIR"
        fi
    done

    # Remove BraveSoftware container if empty
    BRAVE_SUPPORT="$HOME/Library/Application Support/BraveSoftware"
    if [ -d "$BRAVE_SUPPORT" ] && [ -z "$(ls -A "$BRAVE_SUPPORT" 2>/dev/null)" ]; then
        rmdir "$BRAVE_SUPPORT" 2>/dev/null || true
    fi

    # 4. Remove Caches
    log_info "Removing application caches..."
    for ch in $CHANNELS; do
        CACHE_DIR="$HOME/Library/Caches/BraveSoftware/$ch"
        if [ -d "$CACHE_DIR" ]; then
            rm -rf "$CACHE_DIR"
            log_success "Removed cache: $CACHE_DIR"
        fi
    done

    # Remove bundle identifier caches
    BUNDLE_IDS="com.brave.Browser.origin com.brave.Browser.origin.beta com.brave.Browser.origin.nightly"
    for bid in $BUNDLE_IDS; do
        BID_CACHE="$HOME/Library/Caches/$bid"
        if [ -d "$BID_CACHE" ]; then
            rm -rf "$BID_CACHE"
            log_success "Removed bundle cache: $BID_CACHE"
        fi
    done

    BRAVE_CACHE="$HOME/Library/Caches/BraveSoftware"
    if [ -d "$BRAVE_CACHE" ] && [ -z "$(ls -A "$BRAVE_CACHE" 2>/dev/null)" ]; then
        rmdir "$BRAVE_CACHE" 2>/dev/null || true
    fi

    # 5. Remove Preferences & defaults
    log_info "Removing application preferences..."
    for bid in $BUNDLE_IDS; do
        defaults delete "$bid" >/dev/null 2>&1 || true
        PREF_FILE="$HOME/Library/Preferences/$bid.plist"
        if [ -f "$PREF_FILE" ]; then
            rm -f "$PREF_FILE"
            log_success "Removed preferences: $PREF_FILE"
        fi
    done

    # 6. Remove Saved Application State & HTTPStorages
    log_info "Removing saved state, HTTP storages, and crash reports..."
    for bid in $BUNDLE_IDS; do
        SAVED_STATE="$HOME/Library/Saved Application State/$bid.savedState"
        if [ -d "$SAVED_STATE" ]; then
            rm -rf "$SAVED_STATE"
            log_success "Removed saved state: $SAVED_STATE"
        fi

        HTTP_STORAGE="$HOME/Library/HTTPStorages/$bid"
        if [ -d "$HTTP_STORAGE" ]; then
            rm -rf "$HTTP_STORAGE"
            log_success "Removed HTTP storage: $HTTP_STORAGE"
        fi
    done

    # Diagnostic & Crash logs
    rm -f "$HOME/Library/Logs/DiagnosticReports/Brave Origin"* 2>/dev/null || true
    rm -f "$HOME/Library/Application Support/CrashReporter/Brave Origin"* 2>/dev/null || true

    # 7. Clean temporary installer files
    rm -f /tmp/Brave-Origin*.dmg 2>/dev/null || true
    rm -rf /tmp/brave_mount.* 2>/dev/null || true

    # 8. Refresh macOS Dock and LaunchServices
    killall Dock 2>/dev/null || true

    printf "\n${COLOR_GREEN}[✔] Clean slate restored. All Brave Origin data and applications completely removed.${COLOR_RESET}\n\n"
}

perform_uninstall "$@"
