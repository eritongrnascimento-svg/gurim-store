#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
OUT="$ROOT/dist/gurim-store_0.8.5_all.deb"
mkdir -p "$ROOT/dist"
STAGE=$(mktemp -d "$ROOT/dist/.gurim-store-0.8.5.XXXXXX")
trap 'rm -rf "$STAGE"' EXIT

install -Dm644 "$ROOT/empacotamento/control" "$STAGE/DEBIAN/control"
install -Dm755 "$ROOT/src/lume-store" "$STAGE/usr/bin/lume-store"
install -Dm644 "$ROOT/src/assets/icons/gurim-store.svg" "$STAGE/usr/share/icons/hicolor/scalable/apps/gurim-store.svg"
install -Dm644 "$ROOT/src/assets/icons/gurim-icones.svg" "$STAGE/usr/share/icons/hicolor/scalable/apps/gurim-icones.svg"
install -Dm644 "$ROOT/empacotamento/lume-store.desktop" "$STAGE/usr/share/applications/lume-store.desktop"
install -Dm644 "$ROOT/LICENSE" "$STAGE/usr/share/doc/gurim-store/LICENSE"
install -Dm644 "$ROOT/empacotamento/copyright" "$STAGE/usr/share/doc/gurim-store/copyright"
gzip -9n -c "$ROOT/empacotamento/changelog" > "$STAGE/usr/share/doc/gurim-store/changelog.gz"
chmod 0644 "$STAGE/usr/share/doc/gurim-store/changelog.gz"

# Preserve a stable source release timestamp so independent package builds
# produce the same archive bytes.
export SOURCE_DATE_EPOCH=1798722000
find "$STAGE" -exec touch -h -d '@1798722000' {} +

dpkg-deb --root-owner-group --build "$STAGE" "$OUT"
printf 'Pacote criado: %s\n' "$OUT"
sha256sum "$OUT"
