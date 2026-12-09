#!/bin/sh
# Deploy Hearthside to Onyx testnet. Prerequisite: deployer address
# g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd funded from https://faucet.gno.land
# (human captcha). Run from repo root with gnokey on PATH.
set -eu
cd "$(dirname "$0")/../realm"
gnokey maketx addpkg \
  -pkgpath "gno.land/r/g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd/hearthside" \
  -pkgdir . \
  -gas-fee 5000ugnot -gas-wanted 5000000 \
  -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 \
  -simulate only hearthside
echo "Simulation OK. Re-run without -simulate only to broadcast."
