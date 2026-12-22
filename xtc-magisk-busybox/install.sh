#!/system/bin/sh
SRC=$(dirname "$0")
[ -d "$SRC" ] || SRC=/data/local/tmp/z6tools
DST=/data/adb/magisk
mkdir -p "$DST" || exit 1
cp -f "$SRC/busybox" "$DST/busybox" || exit 1
cp -f "$SRC/util_functions.sh" "$DST/util_functions.sh" || exit 1
chmod 755 "$DST/busybox"
chmod 644 "$DST/util_functions.sh"
mkdir -p "$DST/bin"
"$DST/busybox" --install -s "$DST/bin" >/dev/null 2>&1
if [ ! -x "$DST/bin/unzip" ]; then
  for a in unzip awk sed gzip chmod chown cp mkdir find chcon; do
    ln -sf "$DST/busybox" "$DST/bin/$a" 2>/dev/null
  done
fi
echo "busybox: $("$DST/busybox" --help 2>&1 | head -1)"
echo "applets: $(ls "$DST/bin" | wc -l)"
echo "unzip test: $("$DST/bin/unzip" 2>&1 | head -1)"
echo "DONE"
