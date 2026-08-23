#!/usr/bin/env bash
#
# One-click deploy BYL-cptsd-toolkit to AI agent skill directories.
# Detects Codex / WorkBuddy / Claude Code / generic ~/.agents and copies
# the BYL-cptsd-toolkit folder into their skills directory.
#
# Usage:
#   ./install.sh                 # auto-detect installed agents
#   ./install.sh -a codex        # force a single target
#   ./install.sh -a custom -d /path/to/skills
#   ./install.sh -f              # overwrite existing install
#   ./install.sh -u              # uninstall
#   ./install.sh -l              # list detected directories
#
set -euo pipefail

SKILL_NAME="BYL-cptsd-toolkit"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/${SKILL_NAME}"

AGENT=""
DIR=""
FORCE=0
UNINSTALL=0
LIST=0

while [[ $# -gt 0 ]]; do
    case "$1" in
        -a|--agent) AGENT="$2"; shift 2 ;;
        -d|--dir)   DIR="$2";  shift 2 ;;
        -f|--force) FORCE=1; shift ;;
        -u|--uninstall) UNINSTALL=1; shift ;;
        -l|--list)  LIST=1; shift ;;
        -h|--help)
            sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
            exit 0 ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

if [[ ! -f "${SOURCE_DIR}/SKILL.md" ]]; then
    echo "Error: source skill not found next to this script: ${SOURCE_DIR}" >&2
    exit 1
fi

CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
declare -A TARGETS=(
    [codex]="${CODEX_HOME}/skills"
    [workbuddy]="${HOME}/.workbuddy/skills"
    [claude]="${HOME}/.claude/skills"
    [agents]="${HOME}/.agents/skills"
)

if [[ "$LIST" -eq 1 ]]; then
    echo "Detected agent skills directories:"
    for key in codex workbuddy claude agents; do
        path="${TARGETS[$key]}"
        if [[ -d "$path" ]]; then state="present"; else state="missing"; fi
        printf '  %-10s %s  [%s]\n' "$key" "$path" "$state"
    done
    if [[ -z "$DIR" && -z "$AGENT" ]]; then
        echo "Hint: use -a custom -d /path/to/skills to deploy to a custom directory."
    fi
    exit 0
fi

select_targets() {
    declare -A result=()
    if [[ -n "$AGENT" ]]; then
        if [[ "$AGENT" == "custom" ]]; then
            if [[ -z "$DIR" ]]; then
                echo "Error: use -d <path> together with -a custom." >&2
                exit 1
            fi
            result[custom]="$DIR"
        else
            result[$AGENT]="${TARGETS[$AGENT]:-}"
        fi
    else
        for key in codex workbuddy claude agents; do
            if [[ -d "${TARGETS[$key]}" ]]; then
                result[$key]="${TARGETS[$key]}"
            fi
        done
    fi
    if [[ ${#result[@]} -eq 0 ]]; then
        echo "No agent skills directory detected." >&2
        echo "Install an agent first, or use: ./install.sh -a custom -d /path/to/skills" >&2
        exit 1
    fi
    for key in "${!result[@]}"; do
        echo "$key ${result[$key]}"
    done
}

while read -r key dest; do
    if [[ "$UNINSTALL" -eq 1 ]]; then
        if [[ -d "$dest/$SKILL_NAME" ]]; then
            rm -rf "$dest/$SKILL_NAME"
            echo "[$key] removed: $dest/$SKILL_NAME"
        else
            echo "[$key] not installed, skip."
        fi
        continue
    fi

    mkdir -p "$dest"
    if [[ -d "$dest/$SKILL_NAME" ]]; then
        if [[ "$FORCE" -eq 1 ]]; then
            rm -rf "$dest/$SKILL_NAME"
            echo "[$key] existing install overwritten."
        else
            echo "[$key] already installed, use -f to overwrite: $dest/$SKILL_NAME"
            continue
        fi
    fi

    cp -R "$SOURCE_DIR" "$dest/$SKILL_NAME"
    if [[ -f "$dest/$SKILL_NAME/SKILL.md" ]]; then
        echo "[$key] installed -> $dest/$SKILL_NAME"
    else
        echo "Error: [$key] install verification failed: $dest/$SKILL_NAME" >&2
        exit 1
    fi
done < <(select_targets)

echo ""
echo "Done. BYL-cptsd-toolkit is now available to your AI agent."
