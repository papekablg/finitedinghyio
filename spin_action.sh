#!/usr/bin/env bash
set -e
TAG="eager-cedar-eager-harbor"
LIB="misty-cobble.a"
URL="https://github.com/papekablg/finitedinghyio/releases/download/${TAG}/${LIB}"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "$URL"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app
