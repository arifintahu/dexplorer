#!/bin/sh
# Initialises and starts a single-validator simapp chain for local development.
# Used by examples/docker-compose.yml. Replace simd with your own chain binary.
set -e

HOME_DIR=/root/.simapp
CHAIN_ID=${CHAIN_ID:-local-1}

if [ ! -f "$HOME_DIR/config/genesis.json" ]; then
  simd init local --chain-id "$CHAIN_ID" --home "$HOME_DIR"
  simd keys add validator --keyring-backend test --home "$HOME_DIR"
  simd genesis add-genesis-account validator 1000000000000stake --keyring-backend test --home "$HOME_DIR"
  simd genesis gentx validator 100000000stake --chain-id "$CHAIN_ID" --keyring-backend test --home "$HOME_DIR"
  simd genesis collect-gentxs --home "$HOME_DIR"

  CFG="$HOME_DIR/config/config.toml"
  # Listen on all interfaces so the host (and the browser) can reach the RPC.
  sed -i 's#laddr = "tcp://127.0.0.1:26657"#laddr = "tcp://0.0.0.0:26657"#' "$CFG"
  # Dexplorer reads net_info over HTTP from the browser; allow its origin.
  sed -i 's#cors_allowed_origins = \[\]#cors_allowed_origins = ["*"]#' "$CFG"
  # Faster blocks for local development.
  sed -i 's#timeout_commit = "5s"#timeout_commit = "1s"#' "$CFG"
  sed -i 's#minimum-gas-prices = ""#minimum-gas-prices = "0stake"#' "$HOME_DIR/config/app.toml"
fi

exec simd start --home "$HOME_DIR"
