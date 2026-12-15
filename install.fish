#!/usr/bin/env fish
set -e
set -u

set script_dir (cd (status dirname); and pwd)

if test -d "$script_dir/templates"
    set templates_dir "$script_dir/templates"
else if test -d "$script_dir/../templates"
    set templates_dir (cd "$script_dir/../templates"; and pwd)
else
    echo "No templates/ directory found near $script_dir" >&2
    exit 1
end

if set -q XDG_DATA_HOME; and test -n "$XDG_DATA_HOME"
    set data_home "$XDG_DATA_HOME"
else if test (uname -s) = "Darwin"
    set data_home "$HOME/Library/Application Support"
else
    set data_home "$HOME/.local/share"
end

set local_pkg_root "$data_home/typst/packages/local"

function parse_toml_val --argument-names key file
    awk -F= -v k="$key" '
      $1 ~ "^[[:space:]]*" k "[[:space:]]*$" {
        val = $2
        sub(/^[[:space:]]*["\x27]/, "", val)
        sub(/["\x27][[:space:]]*(#.*)?$/, "", val)
        print val
        exit
      }
    ' "$file"
end

set count 0
for tpl_dir in "$templates_dir"/*
    test -d "$tpl_dir"; or continue
    set manifest "$tpl_dir/typst.toml"
    if not test -f "$manifest"
        echo "Skipping $tpl_dir (missing typst.toml)" >&2
        continue
    end

    set pkg_name (parse_toml_val "name" "$manifest")
    set pkg_version (parse_toml_val "version" "$manifest")

    if test -z "$pkg_name"; or test -z "$pkg_version"
        echo "Skipping $tpl_dir (missing name or version in typst.toml)" >&2
        continue
    end

    set dest_parent "$local_pkg_root/$pkg_name"
    set dest_link "$dest_parent/$pkg_version"

    mkdir -p "$dest_parent"
    ln -sfn "$tpl_dir" "$dest_link"
    echo "Linked @local/$pkg_name:$pkg_version -> $tpl_dir"
    set count (math $count + 1)
end

echo "Done. Installed $count template(s) into $local_pkg_root"
