#!/usr/bin/env bash
# Local verification battery for the portfolio site repository.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

python3 -m py_compile src/build.py
echo "src/build.py: compile OK"

python3 src/build.py
echo "src/build.py: build OK"

for page in dist/index.html dist/projects.html dist/resume.html dist/contact.html dist/404.html dist/sitemap.xml dist/robots.txt; do
  if [ ! -f "$page" ]; then
    echo "build ERROR: missing $page" >&2
    exit 1
  fi
done
echo "dist pages: present"

if grep -rIn -i "montclair\|buckingham\|07043\|hostgator\|cpanel\|public_html\|/home/\|/Users/" src --exclude-dir=.git | grep -v "hardcode-ok"; then
  echo "sanitization ERROR: private marker found in src/" >&2
  exit 1
fi
echo "src privacy scan: OK"

git diff --check
echo "git diff --check: OK"
