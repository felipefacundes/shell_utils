# go.fish — only the Go settings that are actually a user choice.
# See go.sh for why the frozen `go env` dump was retired.
set -q GOPATH; or set -gx GOPATH $HOME/.go
set -q GOPROXY; or set -gx GOPROXY https://proxy.golang.org,direct
set -q GOSUMDB; or set -gx GOSUMDB sum.golang.org

true
