# container-builder-shim

<!-- markdownlint-disable MD013 MD033 -->
<p>
  <img align="left" hspace="20" src="docs/images/container-builder-shim-icon.png" width="147" alt="container-builder-shim icon: a frosted coupling overlapping the standard three-row container service panel" />
  <a href="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/build.yml?query=branch%3Amain"><img alt="CI" src="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/build.yml/badge.svg?branch=main" /></a>
  <a href="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/docs.yml?query=branch%3Amain"><img alt="Documentation" src="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/docs.yml/badge.svg?branch=main" /></a>
  <a href="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/release.yml"><img alt="Releases" src="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/release.yml/badge.svg" /></a>
  <a href="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/current-image.yml?query=branch%3Amain"><img alt="Current image" src="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/current-image.yml/badge.svg?branch=main" /></a>
  <a href="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/sonar.yml?query=branch%3Amain"><img alt="SonarQube" src="https://github.com/stephenlclarke/container-builder-shim/actions/workflows/sonar.yml/badge.svg?branch=main" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Quality Gate Status" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=alert_status" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Coverage" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=coverage" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Bugs" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=bugs" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Code Smells" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=code_smells" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Security Rating" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=security_rating" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Maintainability Rating" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=sqale_rating" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Duplicated Lines" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=duplicated_lines_density" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_container-builder-shim"><img alt="Lines of Code" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_container-builder-shim&amp;metric=ncloc" /></a>
  <img alt="Repo Visitors" src="https://visitor-badge.laobi.icu/badge?page_id=stephenlclarke.container-builder-shim" />
</p>
<br clear="left" />
<br>
<!-- markdownlint-enable MD033 -->

**container-builder-shim** is a lightweight bridge that connects BuildKit's session protocol with containerization's Build API. It enables compatibility between BuildKit (the build engine behind Docker) and containerization by translating messages and file transfers between their respective APIs.

The `stephenlclarke` fork supplies the immutable builder image selected by
[`container`](https://github.com/stephenlclarke/container) through
`BUILDER_SHIM_REPOSITORY`, `BUILDER_SHIM_VERSION`, and `BUILDER_SHIM_DIGEST`.
It is not installed as a Homebrew formula. The canonical stack map, current
image pin, and release policy live in `container-compose`'s
[README](https://github.com/stephenlclarke/container-compose#project-repositories),
[STATUS.md](https://github.com/stephenlclarke/container-compose/blob/main/docs/project/STATUS.md),
and [build and worktree guide](https://github.com/stephenlclarke/container-compose/blob/main/docs/guides/BUILD.md).
Publish new shim work as a tagged builder image, resolve the pushed image
digest, and update `container` to consume the digest-pinned image reference. Go
binaries and images in this stack are release-quality artifacts.

New current-image releases also attach `builder.oci.tar` for offline use, its
SHA-256 sidecar, and `container-builder-shim-current-image.json`. The archive
comes from the published registry digest, not a second build. Pin both the
archive checksum and the image digest: the checksum identifies the downloaded
file, while the digest identifies the OCI image index inside it. Earlier
manifest-only releases are not modified.

## What It Does

- **Protocol Translation:**
  - Translates session protocol messages from BuildKit into requests understood by containerization.

- **Session Management:**
  - Handles file synchronization, image resolution, build output streaming, and caching.

## Key Components

- **FSSync:** Transfers local files required for builds.
- **Resolver:** Resolves image references and tags.
- **ContentStore:** Retrieves and caches build dependencies like base images and layers.
- **Exporter:** Provides the final built image, including metadata and manifests.
- **IO Stream:** Streams real-time build logs and progress updates.

## Documentation

Browse the [container-builder-shim DocC developer guide](https://stephenlclarke.github.io/api/container-builder-shim/) in the integrated container developer API collection. The guide documents the Go package boundaries and links to the fork source; DocC does not synthesize Swift symbol pages for the Go implementation.

The generated guide follows [Stephen's fork](https://github.com/stephenlclarke/container-builder-shim). Use the [Apple upstream repository](https://github.com/apple/container-builder-shim) as the secondary reference for the original project.

Build the same static guide locally with `make docs`, then run `make serve-docs` and open <http://localhost:8000/>.

## How It Works

```mermaid
%%{init: {'theme': 'base', 'themeVariables': {
  'primaryColor': '#EFF6FF',
  'primaryBorderColor': '#2563EB',
  'lineColor': '#2563EB',
  'clusterBkg': '#EFF6FF',
  'clusterBorder': '#2563EB'
}}}%%

flowchart LR
  classDef soft fill:#EFF6FF,stroke:#2563EB,stroke-width:2px,rx:8,ry:8,color:#111827;
  client["container build ...\n(macOS host)"]
  subgraph boundary["Builder Container"]
    direction LR
    shim["container‑builder-shim"]
    buildkit["buildkitd"]
    shim -- "BuildKit API (gRPC)" --> buildkit
  end

  client -- "Builder API" --> shim

```

1. BuildKit initiates a session via gRPC.
2. container-builder-shim intercepts session requests (file sync, image resolution, etc.).
3. Requests are translated to containerization's Build API format and forwarded to the macOS host over a bidirectional gRPC stream.
4. The macOS host processes the request (serving context files, resolving images, etc.) and streams the response back.
5. Build output and metadata flow back through container-builder-shim to BuildKit.

## Build Attestations

The shim accepts gRPC-safe attestation metadata keys from the host and
forwards them into BuildKit's `SolveOpt.FrontendAttrs`:

- `attest-provenance` becomes `attest:provenance`
- `attest-sbom` becomes `attest:sbom`

Values are parsed with BuildKit's attestation parser before the solve starts,
so invalid CSV-style attestation parameters fail early. This keeps
`container build --provenance` and `container build --sbom` behavior aligned
with BuildKit while leaving attestation generation to BuildKit itself.

## Development

The race-instrumented test target runs only on GitHub-hosted Actions.
Use the ordinary test target for local builds.

Use `make test`, `make vet`, `make lint`, and `make coverage` before publishing changes. Run `make sonar-scan` after coverage when a SonarQube token is available; the scan records the exact commit as the project version and waits for the previous-version quality gate. `make lint` runs a pinned `golangci-lint` through `go run` so the result does not depend on a stale local binary; set `GOLANGCI_LINT=/path/to/golangci-lint` only when you intentionally want to use a known-good installed version.

The builder image runs as root because the shim owns the BuildKit daemon, its Unix socket, and state under `/var/lib/container-builder-shim`. Do not switch the final image to a non-root user without moving those responsibilities and validating a live build.

## Build Context Transfer

Build context files flow from the macOS host to BuildKit through a three-tier pipeline. Each tier has distinct responsibilities; understanding the split is important when working on file-transfer or security-related code.

### Responsibilities

| Tier | Responsibility |
| --- | --- |
| **macOS host** (`container` / `BuildFSSync`) | Owns the context directory. Enforces the context boundary: rejects any request that resolves outside the root. Packs requested files into a tar archive. Does **not** apply `.dockerignore`. |
| **container-builder-shim** (`pkg/fssync`) | Bridges the host's wire format and BuildKit's `filesync` gRPC interface. Receives the tar, unpacks it to a content-addressed local cache, wraps the cache in BuildKit's `fsutil` filter for `.dockerignore` exclusions, and presents the result to BuildKit via `DiffCopy`. |
| **BuildKit** | Owns all Dockerfile copy semantics: when to dereference symlinks, how to recurse directories, and how `.dockerignore` patterns are interpreted. Drives the transfer by sending `Walk` requests with `followpaths` and `exclude-patterns`. |

### Primary data flow

```text
BuildKit ──► shim Walk (followpaths, exclude-patterns)
         ──► host: resolve globs, pack matching paths into tar
         ◄── tar stream
shim unpacks tar to content-addressed cache and wraps it in fsutil's .dockerignore filter
BuildKit ◄── DiffCopy PACKET_STAT   (one entry per file/dir/symlink)
BuildKit ──► PACKET_REQ             (for each regular file it needs)
BuildKit ◄── PACKET_DATA            (shim reads from local cache)
```

Before a context enters the cache, the shim verifies the host-provided SHA-256 against the received archive. It extracts under a per-context lock into a temporary directory and atomically publishes a completion-marked cache entry. Incomplete or symlinked cache entries are never reused. Synthetic Dockerfile inputs are emitted from the active build request and are not stored in the shared cache, so separate `-f` Dockerfiles cannot affect one another.

There is also a fallback path (`Info` → `Read`) used by `FS.Open` when the local cache is unpopulated — a narrow race window at the start of a build. The host enforces the same boundary rules on this path.

### Context boundary rules

These rules govern how files are selected, transferred, and presented. They reflect standard Docker build semantics and are enforced jointly by the host and the shim.

1. **Context boundary.** All files served to BuildKit must physically reside within the context root on the macOS host. Any request that resolves outside the root — whether by direct path or symlink chain — is rejected by the host.

2. **Out-of-context symlinks.** A symlink whose target lies outside the context root is present in the tar as a symlink entry, but its target is not included. BuildKit will fail to dereference it during `COPY`/`ADD` because the target is absent from the unpacked context. Symlinks in a build context should refer only to paths within the context root.

3. **In-context file symlink.** The host includes both the symlink entry and its target file in the tar. BuildKit dereferences the symlink during `COPY`/`ADD`; the result in the image is a regular file containing the target's content, not a symlink.

4. **In-context directory symlink.** The host follows the symlink and includes the directory's contents in the tar, applying rule 1 to every entry discovered through it. BuildKit recurses the directory during `COPY`/`ADD` as if it were a plain directory.

5. **Dangling symlink.** A symlink that is lexically within the context root but whose target cannot be resolved causes the target to be absent from the tar; BuildKit fails at `COPY`/`ADD` time.

### `.dockerignore`

`.dockerignore` filtering is the shim's responsibility, not the host's. After unpacking the tar, the shim wraps the cache directory in BuildKit's `fsutil` filter and applies the decoded `exclude-patterns` received from BuildKit before emitting `PACKET_STAT` entries. BuildKit marks URL-encoded metadata when patterns contain non-ASCII characters; the shim decodes each value and preserves literal commas within individual patterns. This preserves Docker-compatible negation behavior, including re-emitting excluded parent directories before re-included descendants. The host has no knowledge of `.dockerignore`.

### `followpaths`

`followpaths` is a comma-separated list of glob patterns identifying which context paths BuildKit needs for the current build step. The shim forwards it to the host, which resolves the patterns against the context root to determine which files to pack into the tar.

If BuildKit does not supply `followpaths`, the shim falls back to `addedGlobs`: source paths pre-computed by scanning the Dockerfile AST for `COPY`, `ADD`, and `RUN --mount=type=bind` instructions (see `pkg/build/buildopts.go`).

## Contributing

Contributions to container-builder-shim are welcomed and encouraged. See the
[contributing guide](CONTRIBUTING.md) for development and review requirements.
