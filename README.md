# windsock

Socket.IO / Engine.IO text-frame primitives for Gleam.

> **Status:** pre-1.0. API unstable. Not published on Hex.

## What it does

- Encodes Socket.IO event packets: `42["event", ...args]`.
- Decodes Socket.IO event packets into an event name plus positional dynamic args.
- Exposes Engine.IO heartbeat packet constants: ping `2`, pong `3`.

`windsock` is intentionally narrow. It does not implement a full Socket.IO client or server, namespaces, binary attachments, ACK packet ids, or Engine.IO transport negotiation.

## Quick start

```gleam
import gleam/json
import windsock

pub fn frame() {
  windsock.encode("submitOp", [json.string("client-1"), json.preprocessed_array([])])
}
```

## Development

Install [mise](https://mise.jdx.dev/), then install the tools from `mise.toml`:

```sh
mise install
mise exec -- just
```

mise manages Erlang, Gleam, Node.js, pnpm, just 1.59.0, and the native
[Trellis](https://github.com/tylerbutler/trellis) 1.8.0 CLI. Trellis discovers
the root Gleam package automatically. The `git_only` publishing lifecycle in
`gleam.toml` keeps changelogs, versioning, git tags, and GitHub Releases enabled,
but excludes the package from Hex publishing.
The package defaults to Erlang, while build, test, and check cover both Erlang
and JavaScript.

```sh
mise exec -- just build         # Compile both targets
mise exec -- just test          # Run tests on both targets
mise exec -- just check         # Type-check both targets
mise exec -- just format        # Format Gleam source
mise exec -- just format-check  # Check formatting without changing files
mise exec -- just docs          # Generate Gleam API documentation
mise exec -- just ci            # Non-mutating format-check, check, test, build
```

Tests use [Unitest](https://hexdocs.pm/unitest/) (`jtdowney/unitest`) with
`unitest.main()` in `test/windsock_test.gleam`. Add public functions ending in
`_test` and use native Gleam `let assert` patterns, compatible with the package's
Gleam >= 1.7 minimum.

## Website builds

The Astro website is in `website/`. mise installs pnpm 10.11.1, matching the pin
in `website/package.json`. From the repository root:

```sh
mise exec -- pnpm --dir website install --frozen-lockfile
mise exec -- just site-build
```

Use `mise exec -- just site-dev` for local development and
`mise exec -- just site-preview` to preview a build.

For Cloudflare Workers Builds, set the root directory to `website`, the build
command to `pnpm run build`, the deploy command to `pnpm exec wrangler deploy`,
and the build variable `PNPM_VERSION` to `10.11.1`.

Astro builds the static site in `website/dist/` without a Cloudflare adapter.
The `website/wrangler.jsonc` configuration deploys these files as the
`windsock-website` static-assets Worker, with no Worker script or KV bindings.
The site does not use server-side sessions, so it needs no `SESSION` KV namespace.

When rebuilding an existing adapter-based checkout, remove the generated
`website/dist/` and `website/.wrangler/deploy/` directories first. Otherwise, a
stale `.wrangler/deploy/config.json` can redirect Wrangler to an old generated
configuration containing the unwanted `SESSION` binding. A clean checkout needs
no such cleanup. After building, `pnpm exec wrangler deploy --dry-run` (from
`website/`) checks the static-assets configuration without deploying.

To deploy from your computer, authenticate with Cloudflare, then build and deploy:

```sh
cd website
mise exec -- pnpm exec wrangler login
mise exec -- pnpm run build
mise exec -- pnpm exec wrangler deploy
```

The workspace configuration includes the website root package and permits the
build scripts for `esbuild`, `sharp`, and `workerd`. Keep these settings compatible
with the pinned pnpm version. The `allowBuilds` setting requires pnpm 10.26 or
later and does not apply to pnpm 10.11.1.
