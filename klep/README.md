# Mattermost Team Edition for klep

Open-source Mattermost Team Edition (built from this repository without the
`enterprise` build tag) with two changes on top of the upstream release tag:

- `server/config/client.go`: the GitLab sign-in button is offered on the login
  page and in mobile apps without a license (GitLab OAuth itself already works
  in Team Edition, only the button was hidden).
- `server/channels/app/limits.go`: no hard-coded user limits for unlicensed servers.

Branches are named `vX.Y.Z-klep` and contain one commit on top of upstream `vX.Y.Z`.

## Build

Only the server binary is built; everything else comes from the official
`mattermost-team-X.Y.Z-linux-amd64.tar.gz`, whose `bin/mattermost` is replaced.

```sh
klep/build.sh            # -> klep/mattermost (static linux-amd64)
```

Requires the Go version from `server/go.mod`.
