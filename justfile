# Tomet Website development tasks.

default:
    @just --list

# Start Astro dev server.
dev:
    npm run dev

# Start the dev server against a local tomet checkout instead of the locked
# revision. Only files git tracks there are seen; `path:` would copy `target/`.
dev-local tomet="../tomet":
    nix develop --override-input tomet "git+file:$(realpath {{tomet}})" --command npm run dev

# Build the production site.
build:
    npm run build

# Run Astro check.
check:
    npm run check

# Sync catasto-managed upstream schemas and source repositories.
sync:
    catasto sync

# Generate and update all derived documentation across the workspace.
docs:
    tomet-convert .
    tomet format -i .

# Check that all documents parse, format cleanly, and match export targets.
docs-check:
    catasto check .
    tomet check .
    tomet format --check .
    tomet-convert --check .
    @if [ -f .writ.tmt ] && command -v twrit >/dev/null 2>&1; then \
        twrit check .; \
    fi
