#!/usr/bin/env bash
# Publish a Windows build to the client's Google Drive folder.
#
#   tool/publish_windows_build.sh            # version from pubspec.yaml
#   tool/publish_windows_build.sh v1.2.0
#
# 1. Waits for the GitHub "Windows Build" run for that tag (push the tag first).
# 2. Downloads the installer + portable zip into client_docs/releases/<tag>/.
# 3. Uploads the installer .exe to the Drive folder and makes it
#    "anyone with the link can view".
# 4. Prints the share link (also saved to SHARE_LINK.txt next to the files).
#
# One-time setup on this Mac (opens a browser to sign in to Google):
#   rclone config create caskly-drive drive scope=drive root_folder_id=1LVGW4-FzqlwK5sKDwEUreXQ7is01ucPm
set -euo pipefail

REMOTE="${CASKLY_DRIVE_REMOTE:-caskly-drive}"
cd "$(dirname "$0")/.."

tag="${1:-v$(sed -n 's/^version: \([0-9.]*\).*/\1/p' pubspec.yaml)}"
[[ "$tag" == v* ]] || tag="v$tag"
out="../client_docs/releases/$tag"

command -v gh >/dev/null || { echo "gh (GitHub CLI) is not installed." >&2; exit 1; }
command -v rclone >/dev/null || { echo "rclone is not installed: brew install rclone" >&2; exit 1; }
rclone listremotes | grep -qx "$REMOTE:" || {
  echo "Drive not connected. Run once:" >&2
  echo "  rclone config create $REMOTE drive scope=drive root_folder_id=1LVGW4-FzqlwK5sKDwEUreXQ7is01ucPm" >&2
  exit 1
}

echo "▶ Finding the Windows Build run for $tag …"
run_id=""
for _ in $(seq 1 30); do
  run_id=$(gh run list --workflow windows-build.yml --branch "$tag" -L 1 --json databaseId -q '.[0].databaseId' 2>/dev/null || true)
  [[ -n "$run_id" ]] && break
  sleep 10
done
[[ -n "$run_id" ]] || { echo "No Windows Build run found for $tag. Did you push the tag?" >&2; exit 1; }

echo "▶ Waiting for run $run_id to finish (about 8 min) …"
# `gh run watch` also exits non-zero on a network blip, so ask GitHub for the
# real result (retrying) before calling it a failed build.
result=""
for _ in $(seq 1 60); do
  gh run watch "$run_id" --interval 30 >/dev/null 2>&1 || true
  result=$(gh run view "$run_id" --json status,conclusion -q '.status+" "+.conclusion' 2>/dev/null || true)
  [[ "$result" == completed* ]] && break
  sleep 20
done
if [[ "$result" != "completed success" ]]; then
  echo "Windows Build run $run_id did not succeed (${result:-no answer from GitHub}): gh run view $run_id --log-failed" >&2
  exit 1
fi

echo "▶ Downloading build files to client_docs/releases/$tag/ …"
mkdir -p "$out"
tmp=$(mktemp -d)
gh run download "$run_id" -n Caskly-POS-Windows-Installer -D "$tmp/installer"
gh run download "$run_id" -n Caskly-POS-Windows-Portable-ZIP -D "$tmp/zip" || true
exe=$(find "$tmp/installer" -name '*.exe' | head -1)
[[ -n "$exe" ]] || { echo "The run produced no installer .exe." >&2; exit 1; }
name="Caskly_POS_Setup_$tag.exe"
cp "$exe" "$out/$name"
find "$tmp/zip" -name '*.zip' -exec cp {} "$out/" \; 2>/dev/null || true
rm -rf "$tmp"

echo "▶ Uploading $name to Google Drive …"
rclone copyto "$out/$name" "$REMOTE:$name"
link=$(rclone link "$REMOTE:$name")
echo "$link" > "$out/SHARE_LINK.txt"

echo
echo "✅ $tag installer is on Drive (anyone with the link can download):"
echo "$link"
