#!/usr/bin/env bash
set -euo pipefail

source_theme=/usr/share/plymouth/themes/omarchy
source_icon=/var/lib/omarchy/login/shutdown.png
patch_file=$(dirname -- "${BASH_SOURCE[0]}")/boot-icon.patch

if [[ ! -r "$source_theme/omarchy.script" || ! -r "$source_theme/omarchy.plymouth" || ! -r "$source_icon" ]]; then
  echo "The installed Omarchy Plymouth theme and its generated shutdown icon are required." >&2
  exit 1
fi

build_dir=$(mktemp -d -t omarchy-boot-icon.XXXXXXXX)
if ! patch --batch --forward --fuzz=0 --output="$build_dir/omarchy-boot-icon.script" \
  "$source_theme/omarchy.script" < "$patch_file" >&2; then
  echo "The installed Omarchy Plymouth script does not match this add-on." >&2
  exit 1
fi

cp -- "$source_theme/"*.png "$build_dir/"
cp -- "$source_icon" "$build_dir/boot-icon.png"
sed \
  -e 's/^Name=.*/Name=Omarchy Boot Icon/' \
  -e 's/^Description=.*/Description=Omarchy splash with the shutdown icon at boot./' \
  -e 's@^ImageDir=.*@ImageDir=/usr/share/plymouth/themes/omarchy-boot-icon@' \
  -e 's@^ScriptFile=.*@ScriptFile=/usr/share/plymouth/themes/omarchy-boot-icon/omarchy-boot-icon.script@' \
  "$source_theme/omarchy.plymouth" > "$build_dir/omarchy-boot-icon.plymouth"

printf '%s\n' "$build_dir"
