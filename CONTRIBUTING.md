<!-- Generated from tmtroot/contributing.tmt. Edit that, then `tomet-convert .`. -->

# Contributing to Tomet Website

## Documentation Policy

- All Markdown files (`README.md`, `AGENTS.md`, `CONTRIBUTING.md`, etc.) are generated build artifacts.
Never edit `.md` files directly.
- Always edit the source `.tmt` files under `tmtroot/`.
- Run `just docs` (or `tomet-convert .`) to regenerate Markdown files, and verify with `just docs-check`.

## Commit Convention

All commits must follow the Conventional Commits format: `type(scope): description`.

### Types

- `feat`: New website page, layout, or interactive feature.
- `fix`: Bug fix.
- `docs`: Documentation changes (`.tmt` or generated docs).
- `refactor`: Code restructuring without changing behavior.
- `perf`: Performance improvement.
- `test`: Adding or correcting tests.
- `chore`: Build scripts, CI, dependencies, tooling, repo maintenance.

### Scopes

Use the affected component as the scope:

- **Site / UI**: `site`, `pages`, `components`, `styles`
- **Content**: `content`, `docs`, `examples`
- **Loader**: `loader`, `astro`
- **Infra / Meta**: `nix`, `ci`, `deps`, `docs`

> [!tip]
> If a change spans multiple components or the whole workspace,
> omit the scope or use a broad category (e.g. `refactor: ...` or `chore: update dependencies`).

## Clean Commits Policy

Do not include AI session metadata or trailers (e.g. `Claude-Session:`, `Co-Authored-By:`) in commit messages.
Keep commit logs clean and focused on technical changes.

## Verification

Before committing or submitting changes, ensure all checks pass inside the Nix dev shell (with `just sync` run beforehand so `repos/` is populated):

- `just check`: Runs Astro and TypeScript type/syntax checks (`astro check`) and validates content collection schemas.
- `just build`: Runs the strict production build, failing on any `tometLoader` diagnostic/parse/vault error, missing required entry/HTML, slug collision, or broken internal link/anchor in `dist/`.
- `just docs-check`: Verifies `catasto check .`, `tomet check .`, `tomet format --check .`, and `tomet-convert --check .` on this repository's `.tmt` / `.ctmt` sources, locked dependencies, and generated Markdown files.

