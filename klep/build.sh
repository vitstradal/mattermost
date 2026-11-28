#!/bin/sh
# Builds the Team Edition server binary into klep/mattermost.
set -eu
cd "$(dirname "$0")/../server"
[ -f go.work ] || { go work init; go work use . ./public; }
M=github.com/mattermost/mattermost/server/public/model
VER=$(grep -m1 -oE '"[0-9]+\.[0-9]+\.[0-9]+",' public/model/version.go | tr -d '",')
CGO_ENABLED=0 GOFLAGS=-buildvcs=false go build -trimpath -ldflags "\
 -X $M.BuildNumber=$VER-klep \
 -X '$M.BuildDate=$(date -u)' \
 -X $M.BuildHash=$(git rev-parse HEAD) \
 -X $M.BuildHashEnterprise=none \
 -X $M.BuildEnterpriseReady=false" \
 -o ../klep/mattermost ./cmd/mattermost
../klep/mattermost version | grep -E '^(Version|Build Number|Build Enterprise)'
