#!/bin/sh
# Writes config.js from DEXPLORER_* env vars at container start.
# Runs from nginx's /docker-entrypoint.d/.
#
# DEXPLORER_RPC_ADDRESS set   -> bypass mode: auto-connect, endpoint locked.
# DEXPLORER_RPC_ADDRESS unset -> empty config: the normal connect screen.
# Invalid values are logged and treated as unset, so a stale config from an
# earlier start never survives.

TARGET="${DEXPLORER_CONFIG_PATH:-/usr/share/nginx/html/config.js}"

write() {
  if ! printf 'window.__DEXPLORER_CONFIG__ = %s\n' "$1" > "$TARGET"; then
    echo "dexplorer: could not write $TARGET" >&2
    exit 0
  fi
}

empty() {
  write '{}'
  echo "dexplorer: wrote $TARGET (no bypass mode)"
  exit 0
}

warn() {
  echo "dexplorer: $*; starting without bypass mode" >&2
  empty
}

[ -z "$DEXPLORER_RPC_ADDRESS" ] && empty

# Control characters (tab, newline, ...) would break the generated JS string.
# The trailing x keeps $(...) from stripping a final newline.
nocntrl() {
  [ "$(printf '%sx' "$2" | tr -d '[:cntrl:]')" = "${2}x" ] && return 0
  warn "$1 contains a control character"
}
nocntrl DEXPLORER_RPC_ADDRESS "$DEXPLORER_RPC_ADDRESS"
nocntrl DEXPLORER_CHAIN_NAME "$DEXPLORER_CHAIN_NAME"

case "$DEXPLORER_RPC_ADDRESS" in
  http://?*|https://?*|ws://?*|wss://?*) ;;
  *) warn "DEXPLORER_RPC_ADDRESS must start with http://, https://, ws:// or wss://, got '$DEXPLORER_RPC_ADDRESS'" ;;
esac

# Escape backslash first, then double quote.
esc() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'; }

RPC=$(esc "$DEXPLORER_RPC_ADDRESS")
NAME=$(esc "$DEXPLORER_CHAIN_NAME")

write "{ \"rpcAddress\": \"$RPC\", \"chainName\": \"$NAME\" }"
echo "dexplorer: wrote $TARGET (bypass mode: $DEXPLORER_RPC_ADDRESS)"
