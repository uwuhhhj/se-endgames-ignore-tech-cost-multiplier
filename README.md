# se-endgames-ignore-tech-cost-multiplier

Factorio / Space Exploration mod that removes the technology cost multiplier from infinite endgame research and rewrites infinite research cost growth to `min(1000 + (L - 1) * 1000, 100000)`.

## Compatibility

- Factorio 2.1
- Space Exploration

## GitHub releases

This repository includes a GitHub Actions workflow that packages the mod as a Factorio-ready ZIP artifact on every push to `main` and attaches the ZIP to GitHub Releases when a tag matching `v*` is pushed.
