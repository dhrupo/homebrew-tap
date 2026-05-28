# homebrew-tap

Dhrupo's personal [Homebrew](https://brew.sh) tap.

## Install

```bash
brew install dhrupo/tap/gitshow
```

Or, to add the tap once and then `brew install` by short name:

```bash
brew tap dhrupo/tap
brew install gitshow
```

## Formulae

| Formula | Description |
|---|---|
| [`gitshow`](Formula/gitshow.rb) | Cinematic terminal storytelling engine for Git history |

## How releases are published

This tap is updated automatically by
[GoReleaser](https://goreleaser.com) on every `v*.*.*` tag in the
source repos. See `.goreleaser.yml` and `.github/workflows/release.yml`
in each upstream project.

For a manual bump (e.g. when GoReleaser isn't available), the steps are:

1. Make a GitHub release on the upstream repo for the new tag.
2. Compute the source-tarball SHA256:
   ```bash
   curl -sL https://github.com/dhrupo/<project>/archive/refs/tags/vX.Y.Z.tar.gz \
     | shasum -a 256
   ```
3. Update `url`, `sha256`, and (implicitly via the URL) the version in
   the relevant `Formula/*.rb`.
4. Open a PR or push directly.

## License

MIT — see [LICENSE](./LICENSE).
