# Development

## Build and preview

```sh
python3 src/build.py
cd dist && python3 -m http.server 8000
```

## Validation

```sh
scripts/validate.sh
```

The script compiles `src/build.py`, runs the build, checks the generated pages, scans `src/` for private markers, and runs `git diff --check`.

## Hooks

Enable the tracked hooks once per checkout:

```sh
scripts/install-hooks.sh
```

The hooks check staged content, commit messages, and pushed trees for private markers, and enforce the version and changelog surfaces.

## Versioning and changelog

`VERSION`, the README `Current release:` line, and `CHANGELOG.md` must agree. Every change under `src/`, `scripts/`, or `.githooks/` must stage a `CHANGELOG.md` entry in the same commit. A version bump must add a matching `## [version]` section to `CHANGELOG.md`.

## Release

1. Update `VERSION`, the README `Current release:` line, and `CHANGELOG.md`.
2. Run `scripts/validate.sh`.
3. Commit and push to `main`.
4. Tag the release commit and create a GitHub Release that links to the changelog.
