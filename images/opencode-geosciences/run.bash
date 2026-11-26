#!/bin/bash
#
# Copyright (c) 2026-now Institut des Géosciences de l'Environnement, France.
#
# License: BSD 3-clause "new" or "revised" license (BSD-3-Clause).
#
# Run an interactive shell in the opencode-geosciences container.
#

docstring=$(cat <<'EOF'
Usage: ./run.bash [--ro dir1,dir2,...] [--rw dir3,dir4,...] <sif_file>

Arguments:
  <sif_file>      Path to the Apptainer SIF image file.

Options:
  --help          Print this documentation and exit without error.
  --ro DIRS       Comma-separated list of host directories to mount read-only
                  in the container at the same paths. Can be specified multiple
                  times; all directories are accumulated.
  --rw DIRS       Comma-separated list of host directories to mount read-write
                  in the container at the same paths. Can be specified multiple
                  times; all directories are accumulated.
Example:
  ./run.bash --ro /data,/config --rw /plots myimage.sif

EOF
)

# Parse command-line arguments
sif_file=""
declare -a ro_dirs=()
declare -a rw_dirs=()
while [[ $# -gt 0 ]]; do
    case "$1" in
        --help)
            echo -e "\n${docstring}\n"
            exit 0
            ;;
        --ro)
            IFS=',' read -ra dirs <<< "$2"
            ro_dirs+=("${dirs[@]}")
            shift 2
            ;;
        --rw)
            IFS=',' read -ra dirs <<< "$2"
            rw_dirs+=("${dirs[@]}")
            shift 2
            ;;
        *)
            if [[ -z "$sif_file" ]]; then
                sif_file="$1"
            else
                echo "Error: Unexpected argument: $1" >&2
                exit 1
            fi
            shift
            ;;
    esac
done

# Quality controls on command-line arguments
if [[ -z "$sif_file" ]]; then
    echo "Error: No SIF file specified" >&2
    echo -e "\n${docstring}\n"
    exit 1
fi
if [[ ! -f "$sif_file" ]]; then
    echo "Error: SIF file not found: $sif_file" >&2
    exit 1
fi

# Build "--bind" arguments
bind_args=()
for dir in "${ro_dirs[@]}"; do
    if [[ -d "$dir" ]]; then
        dir_abs="$(cd "${dir}" && pwd -P)"
        bind_args+=("--bind=${dir_abs}:${dir_abs}:ro")
    else
        echo "Warning: Directory does not exist: $dir" >&2
    fi
done
for dir in "${rw_dirs[@]}"; do
    if [[ -d "$dir" ]]; then
        dir_abs="$(cd "${dir}" && pwd -P)"
        bind_args+=("--bind=${dir_abs}:${dir_abs}")
    else
        echo "Warning: Directory does not exist: $dir" >&2
    fi
done

# Create local directories for OpenCode
mkdir -pv ./.opencode_fs/local/share/opencode
mkdir -pv ./.opencode_fs/local/state/opencode
mkdir -pv ./.opencode_fs/config/opencode
mkdir -pv ./.opencode_fs/cache/opencode

# Copy system-wide OpenCode configuration to local OpenCode directories
[ -e ~/.config/opencode/opencode.json ] && cp -Lv ~/.config/opencode/opencode.json ./.opencode_fs/config/opencode/
[ -e ~/.config/opencode/opencode.jsonc ] && cp -Lv ~/.config/opencode/opencode.jsonc ./.opencode_fs/config/opencode/
[ -e ~/.config/opencode/AGENTS.md ] && cp -Lv ~/.config/opencode/AGENTS.md ./.opencode_fs/config/opencode/
[ -e ~/.config/opencode/skill ] && cp -Lv ~/.config/opencode/skill ./.opencode_fs/config/opencode/
[ -e ~/.config/opencode/skills ] && cp -Lv ~/.config/opencode/skills ./.opencode_fs/config/opencode/

# Start the container
apptainer exec --no-mount home,hostfs,bind-paths --contain \
          --bind ./.opencode_fs/local/share/opencode:/containerhome/$(whoami)/.local/share/opencode \
          --bind ./.opencode_fs/local/state/opencode:/containerhome/$(whoami)/.local/state/opencode \
          --bind ./.opencode_fs/config/opencode:/containerhome/$(whoami)/.config/opencode \
          --bind ./.opencode_fs/cache/opencode:/containerhome/$(whoami)/.cache/opencode \
          "${bind_args[@]}" \
          "$sif_file" \
          /bin/bash
