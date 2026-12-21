# Security

This repository is public. Keep private data out of every file, commit message, and pull request text.

## What must never appear

- Home address, city, phone number, or other personal contact details beyond the public email and profile links.
- Hosting details, server paths, or deployment credentials.
- API keys, tokens, passwords, or private keys.
- File metadata (EXIF, GPS, camera data) in images.
- Internal notes, local paths, or private workspace names.

## Public-surface gate

The tracked hooks and `scripts/pr-text-gate.sh` scan staged content, commit messages, pushed trees, and pull request text for private markers. A local denylist can be kept in `.private-sanitize.txt`; that file is ignored and never committed.

Do not bypass a failed check with `--no-verify`. Fix the flagged file and stage the change.

## Images and PDFs

Images published from this repository must be web-sized and have their metadata stripped. The resume PDF carries only its title and author metadata.

## Reporting

If private data is found in the repository or its history, remove it and rotate any exposed credential.
