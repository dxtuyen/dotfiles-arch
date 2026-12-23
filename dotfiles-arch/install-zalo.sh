#!/usr/bin/env bash
set -euo pipefail

readonly repo='VN-Linux-Family/zalo-for-linux'
readonly install_dir="$HOME/.local/opt/zalo-for-linux"
readonly appimage="$install_dir/Zalo.AppImage"
readonly version_file="$install_dir/version"
readonly desktop_dir="$HOME/.local/share/applications"

case "$(uname -m)" in
  x86_64) asset_arch='x86_64' ;;
  aarch64) asset_arch='aarch64' ;;
  *)
    printf 'Unsupported architecture: %s\n' "$(uname -m)" >&2
    exit 1
    ;;
esac

if ! command -v curl >/dev/null 2>&1 || ! command -v jq >/dev/null 2>&1; then
  echo 'This installer requires curl and jq.' >&2
  exit 1
fi

release=$(curl --fail --location --silent --show-error \
  "https://api.github.com/repos/$repo/releases/latest")
version=$(jq -er '.tag_name | select(type == "string" and length > 0)' <<<"$release")
asset=$(jq -cer --arg arch "$asset_arch" '
  [.assets[] | select(.name | endswith($arch + ".AppImage"))]
  | sort_by(if (.name | contains("+ZaDark-")) then 0 else 1 end)
  | first // error("No AppImage found for architecture " + $arch)
' <<<"$release")
asset_name=$(jq -er '.name' <<<"$asset")
asset_url=$(jq -er '.browser_download_url' <<<"$asset")
digest=$(jq -r '.digest // empty' <<<"$asset")

mkdir -p "$install_dir" "$desktop_dir"
if [[ ! -x "$appimage" || ! -f "$version_file" || $(<"$version_file") != "$version" ]]; then
  download=$(mktemp "$install_dir/.Zalo.XXXXXX.AppImage")
  trap 'rm -f "$download"' EXIT
  curl --fail --location --show-error --retry 3 --output "$download" "$asset_url"

  if [[ "$digest" != sha256:* ]]; then
    echo "GitHub did not provide a SHA-256 digest for $asset_name; refusing to install." >&2
    exit 1
  fi
  if ! printf '%s  %s\n' "${digest#sha256:}" "$download" | sha256sum --check --status; then
    echo "SHA-256 verification failed for $asset_name." >&2
    exit 1
  fi

  chmod 755 "$download"
  mv -f "$download" "$appimage"
  trap - EXIT
  printf '%s\n' "$version" >"$version_file"
else
  printf 'Zalo %s is already installed; skipping download.\n' "$version"
fi

cat >"$desktop_dir/zalo.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Zalo
Comment=Zalo for Linux
Exec=$appimage %U
Icon=applications-internet
Terminal=false
Categories=Network;InstantMessaging;
StartupWMClass=Zalo
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$desktop_dir"
fi

printf 'Zalo %s is ready. Launch it from your application menu.\n' "$version"
