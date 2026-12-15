#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
TEMPLATES_DIR="$REPO_ROOT/templates"

if [ -n "${XDG_DATA_HOME:-}" ]; then
  DATA_HOME="$XDG_DATA_HOME"
elif [ "$(uname -s)" = "Darwin" ]; then
  DATA_HOME="$HOME/Library/Application Support"
else
  DATA_HOME="$HOME/.local/share"
fi

LOCAL_PKG_ROOT="$DATA_HOME/typst/packages/local"

parse_toml_val() {
  awk -F= -v k="$1" '
    $1 ~ "^[[:space:]]*" k "[[:space:]]*$" {
      val = $2
      sub(/^[[:space:]]*["'\'']/, "", val)
      sub(/["'\''][[:space:]]*(#.*)?$/, "", val)
      print val
      exit
    }
  ' "$2"
}

if [ ! -d "$TEMPLATES_DIR" ]; then
  printf 'No templates/ directory found at %s\n' "$TEMPLATES_DIR" >&2
  exit 1
fi

count=0
for tpl_dir in "$TEMPLATES_DIR"/*; do
  [ -d "$tpl_dir" ] || continue
  manifest="$tpl_dir/typst.toml"
  [ -f "$manifest" ] || {
    printf 'Skipping %s (missing typst.toml)\n' "$tpl_dir" >&2
    continue
  }

  pkg_name=$(parse_toml_val "name" "$manifest")
  pkg_version=$(parse_toml_val "version" "$manifest")

  if [ -z "$pkg_name" ] || [ -z "$pkg_version" ]; then
    printf 'Skipping %s (missing name or version in typst.toml)\n' "$tpl_dir" >&2
    continue
  fi

  dest_parent="$LOCAL_PKG_ROOT/$pkg_name"
  dest_link="$dest_parent/$pkg_version"

  mkdir -p "$dest_parent"
  ln -sfn "$tpl_dir" "$dest_link"
  printf 'Linked @local/%s:%s -> %s\n' "$pkg_name" "$pkg_version" "$tpl_dir"
  count=$((count + 1))
done

printf 'Done. Installed %d template(s) into %s\n' "$count" "$LOCAL_PKG_ROOT"
