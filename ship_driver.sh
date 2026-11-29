#!/usr/bin/env bash
set -e
REPO="zellalamosst/wildthreadhub"
TAG="eager-delta-frosty-forest"
LIB="fractal-attenuator.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app
