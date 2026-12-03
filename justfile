alias b := build
alias t := test
alias f := format
alias l := format-check
alias lint := format-check
alias pr := ci

default:
    @just --list

# Compile both Erlang and JavaScript targets
build:
    trellis run build --target all

# Run the same tests on both targets
test:
    trellis run test --target all

# Type-check both targets
check:
    trellis run check --target all

# Generate Gleam API documentation
docs:
    trellis run docs

format:
    trellis run format

format-check:
    trellis run format --check

# Validate without modifying source files
ci: format-check check test build

site-build:
    cd website && pnpm run build

site-dev:
    cd website && pnpm run dev

site-preview:
    cd website && pnpm run preview
