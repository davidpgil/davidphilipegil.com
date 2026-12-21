# Getting started

The live site is at https://davidphilipegil.com.

## Requirements

- Python 3 (standard library only)
- Git

## Clone

```sh
git clone https://github.com/davidpgil/davidphilipegil.com.git
cd davidphilipegil.com
```

## Build

```sh
python3 src/build.py
```

The build writes the site into `dist/`. Nothing in `src/` is modified.

## Preview

```sh
cd dist
python3 -m http.server 8000
```

Open http://localhost:8000 in a browser.

## Validate

```sh
scripts/validate.sh
```

The script compiles the build, runs it, checks the output, and runs `git diff --check`.
