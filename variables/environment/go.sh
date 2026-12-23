# shellcheck shell=bash
# go.sh — only the Go settings that are actually a user choice.
# The old file was a frozen `go env` dump: it pinned GOARCH/GOHOSTARCH
# to amd64, GOMOD to /dev/null and GOGCCFLAGS to a dead /tmp path,
# breaking the toolchain on ARM, macOS and Termux. Everything else is
# the toolchain's business (`go env -w` persists real preferences).
export GOPATH="${GOPATH:-$HOME/.go}"
export GOPROXY="${GOPROXY:-https://proxy.golang.org,direct}"
export GOSUMDB="${GOSUMDB:-sum.golang.org}"
