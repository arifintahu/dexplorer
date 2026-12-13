#!/bin/sh
# Tests for docker/40-dexplorer-config.sh. Run: sh docker/test-config.sh
# Needs node to evaluate the generated file.
DIR=$(cd "$(dirname "$0")" && pwd)
SCRIPT="$DIR/40-dexplorer-config.sh"
pass=0
fail=0

ok() { pass=$((pass + 1)); }
bad() { fail=$((fail + 1)); echo "FAIL: $1"; }

# run <env assignments...>; sets OUT (path), ERR (stderr file), RC
run() {
  OUT=$(mktemp -u)
  ERR=$(mktemp)
  env -i PATH="$PATH" DEXPLORER_CONFIG_PATH="$OUT" "$@" sh "$SCRIPT" >/dev/null 2>"$ERR"
  RC=$?
}

# Evaluates the generated file and prints window.__DEXPLORER_CONFIG__ as JSON.
cfg() {
  node -e "const window={};eval(require('fs').readFileSync(process.argv[1],'utf8'));process.stdout.write(JSON.stringify(window.__DEXPLORER_CONFIG__))" "$1"
}

# expect <name> <expected JSON>
expect() {
  f=$fail
  [ $RC -eq 0 ] || bad "$1: exit $RC"
  got=$(cfg "$OUT") || bad "$1: generated file does not evaluate"
  [ "$got" = "$2" ] || bad "$1: got $got, want $2"
  [ $fail -eq $f ] && ok
  rm -f "$OUT" "$ERR"
}

run
expect unset '{}'

run DEXPLORER_RPC_ADDRESS=http://localhost:26657
expect minimal '{"rpcAddress":"http://localhost:26657","chainName":""}'

run DEXPLORER_RPC_ADDRESS=wss://rpc.example:443 DEXPLORER_CHAIN_NAME=Example
expect named '{"rpcAddress":"wss://rpc.example:443","chainName":"Example"}'

run DEXPLORER_RPC_ADDRESS=http://localhost:26657 'DEXPLORER_CHAIN_NAME=My "Dev" \Chain'
expect escaped '{"rpcAddress":"http://localhost:26657","chainName":"My \"Dev\" \\Chain"}'

run DEXPLORER_RPC_ADDRESS=http://localhost:26657 "DEXPLORER_CHAIN_NAME=\"; alert(1); \""
expect injection '{"rpcAddress":"http://localhost:26657","chainName":"\"; alert(1); \""}'

run DEXPLORER_RPC_ADDRESS=localhost:26657
grep -q DEXPLORER_RPC_ADDRESS "$ERR" || bad "no scheme: stderr lacks warning"
expect no-scheme '{}'

run 'DEXPLORER_RPC_ADDRESS=javascript:alert(1)'
expect bad-scheme '{}'

run DEXPLORER_RPC_ADDRESS=http://
expect empty-host '{}'

run DEXPLORER_RPC_ADDRESS=http://localhost:26657 "DEXPLORER_CHAIN_NAME=a	b"
grep -q DEXPLORER_CHAIN_NAME "$ERR" || bad "tab: stderr lacks warning"
expect tab '{}'

# A config from an earlier start is replaced when the env is removed.
run DEXPLORER_RPC_ADDRESS=http://localhost:26657
env -i PATH="$PATH" DEXPLORER_CONFIG_PATH="$OUT" sh "$SCRIPT" >/dev/null 2>"$ERR"
RC=$?
expect stale-cleared '{}'

echo "$pass passed"
[ $fail -eq 0 ]
