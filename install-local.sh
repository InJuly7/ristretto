#!/bin/sh
# Install the custom viewer and its desktop assets for the current user.
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
binary=${1:-"$source_dir/src/ristretto"}
if [ ! -f "$binary" ] || [ ! -x "$binary" ]; then
    printf '%s\n' "Build src/ristretto first, or pass the path to a compiled binary." >&2
    exit 1
fi

bin_dir="$HOME/.local/bin"
data_dir=${XDG_DATA_HOME:-"$HOME/.local/share"}
icon_dir="$data_dir/icons/hicolor/scalable/apps"
applications_dir="$data_dir/applications"

mkdir -p "$bin_dir" "$icon_dir" "$applications_dir"
# Replace the executable atomically so an already running viewer can stay open.
staging_binary=$(mktemp "$bin_dir/.ristretto-custom.XXXXXX")
trap 'rm -f "$staging_binary"' EXIT HUP INT TERM
install -m 755 "$binary" "$staging_binary"
mv -f "$staging_binary" "$bin_dir/ristretto-custom"
install -m 644 "$source_dir/icons/scalable/org.xfce.ristretto.svg" "$icon_dir/org.xfce.ristretto.svg"

# Desktop Exec uses its own quoting rules (including literal percent signs).
exec_path=$(printf '%s' "$bin_dir/ristretto-custom" | sed 's/\\/\\\\/g; s/"/\\"/g; s/`/\\`/g; s/\$/\\$/g; s/%/%%/g')
cat > "$applications_dir/ristretto-custom.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Ristretto (Custom)
Name[zh_CN]=Ristretto（定制版）
Comment=Image viewer with wheel scrolling and mouse side-button navigation
Comment[zh_CN]=滚轮上下滚动、鼠标侧键切图、无幻灯片放映
Exec="$exec_path" %U
Icon=$icon_dir/org.xfce.ristretto.svg
Terminal=false
Categories=Graphics;Viewer;
MimeType=image/svg+xml;image/png;image/jpeg;image/webp;image/gif;image/bmp;image/tiff;
StartupNotify=true
StartupWMClass=ristretto
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$applications_dir"
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache --ignore-theme-index "$data_dir/icons/hicolor" >/dev/null 2>&1 || true
fi
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
fi
printf '%s\n' "Installed $bin_dir/ristretto-custom with its icon and desktop launcher."
