# edumatrix-vs

Repository placeholder for **EduMatrix VS**.

## Status

The previous `Zip.zip` archive containing an old `.env` file was removed in commit `1a91eac`. No application source code is currently checked into `main`.

> **Security notice:** Because the removed archive remains reachable in Git history, make sure any credentials that were present in that old `.env` file have been rotated, and optionally rewrite history with [`git-filter-repo`](https://github.com/newren/git-filter-repo) if you want the blob removed permanently.

## Repository Hygiene & CI

This repository includes an automated check to prevent accidental commits of:

- `.env` files (`.env.example` is allowed)
- Compressed archives (`*.zip`, `*.tar`, `*.tar.gz`, `*.tgz`, `*.rar`, `*.7z`)
- `node_modules/` directories

Run the check locally before committing:

```bash
bash scripts/check-repo-hygiene.sh
```

The same check runs automatically via GitHub Actions (`.github/workflows/ci.yml`) on every push and pull request targeting `main`.
