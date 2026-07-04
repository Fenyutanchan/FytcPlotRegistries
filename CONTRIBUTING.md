# Contributing to FytcPlotRegistries

Thanks for your interest in improving `FytcPlotRegistries`! This document
describes the local development workflow and the commit message
convention used in this repository.

`FytcPlotRegistries` is a small, single-purpose Julia package, so the
contribution process is intentionally lightweight.

## Development Setup

1. Install a recent Julia release (CI tracks the latest stable `1.x`).
2. Clone the repository and instantiate the project environment:

   ```julia
   pkg> activate .
   pkg> instantiate
   ```

   Equivalently, from the shell:

   ```bash
   julia --project=. -e 'using Pkg; Pkg.instantiate()'
   ```

## Running Tests

Run the full test suite before opening a pull request:

```bash
julia --project=. -e 'using Pkg; Pkg.test()'
```

Tests live under `test/`, with `test/runtests.jl` including the individual
test files. CI runs the same suite on Ubuntu and macOS against the latest
stable Julia release.

## Building Documentation

Documentation is generated with `Documenter.jl`. Build it locally with:

```bash
julia --project=docs -e 'using Pkg; Pkg.develop(PackageSpec(path=pwd())); Pkg.instantiate()'
julia --project=docs docs/make.jl
```

The rendered site is written to `docs/build/`. Docstrings are the source
of truth for the API reference, so update them alongside code changes.

## Code Style

- Follow standard Julia conventions: modules and types in `PascalCase`,
  functions and variables in `snake_case`, and mutating functions end
  with `!`.
- Keep the exported API and the docstrings in `src/` in sync.
- Prefer small, focused functions, and avoid adding dependencies beyond
  the standard library unless necessary.
- Add or update tests under `test/` for every behavioural change.

## Release Process

`FytcPlotRegistries` is published through the personal registry
[FytcJuliaRegistries](https://github.com/Fenyutanchan/FytcJuliaRegistries).
To cut a release:

1. Bump `version` in `Project.toml` following semantic versioning.
2. Update `[compat]` bounds whenever dependencies change.
3. Make sure the test suite and the documentation build pass on `main`.
4. Register the new version in the registry (e.g. via `Registrator` or
   the registry's own workflow).

## Commit Message Convention

### Format

```
<scope>(<target>): <subject>

<body>

<footer>
```

- All lines must not exceed 72 characters.
- All commit messages are written in English.

### Subject

- Must not exceed 50 characters.
- Use imperative mood (e.g., `add`, not `added` / `adding`).
- Do not end with a period.
- Start with a lowercase letter unless the first word is a proper noun.

### Scope and Target

The scope identifies the dimension of the repository affected by the change.

| Scope | Meaning | Target example |
|-------|---------|----------------|
| `src` | Core library code | `registry`, `plot-register`, `prune` |
| `test` | Test suite | `runtests`, `lookup` |
| `docs` | Documentation and docstrings | `index`, `make`, `api` |
| `ci` | GitHub Actions workflows | `ci`, `docs` |
| `deps` | Dependencies and `[compat]` bounds | `TOML`, `compat` |
| `release` | Version bump and registry publication | `v0.1.1` |
| `repo` | Repository housekeeping | `readme`, `gitignore`, `license`, `contributing` |

- `target` is the affected module, function, file, or component, without
  path prefix or file extension.
- When a commit affects multiple scopes equally, join them with `&` and
  use a single `target` that identifies the primary component: e.g.,
  `src&test(prune)` indicates a code change (`src`) that also directly
  updates its tests (`test`). Use this form only when both scopes are
  genuinely primary — do not use `&` for incidental side effects (e.g., a
  `src` change that happens to touch a docstring is `src(...)`, not
  `src&docs(...)`).
- For the `release` scope, `target` is the new version tag rather than a
  component name.

### Body

- Separate from subject with one blank line.
- Use imperative mood.
- Explain **why** the change was made, not **what** was changed (the subject already covers what).
- Each line must not exceed 72 characters.
- Use unordered lists (`-`) to enumerate specific changes.

### Footer

- AI-assisted commits **must** include an `Assisted-by` trailer (see AI Attribution section).
- Purely human commits require no footer trailer.
- The `Co-authored-by` trailer is **prohibited** for AI attribution; use `Assisted-by` exclusively.

### Subject Verbs

| Scenario | Recommended verbs | Example |
|----------|-------------------|---------|
| New feature | `add`, `implement`, `introduce` | `src(prune): add prune_plots! for stale entries` |
| Remove code or file | `remove`, `delete` | `src(unregister): remove deprecated helper` |
| Bug fix | `fix`, `correct` | `src(registry): fix realpath on missing files` |
| Update behaviour | `update`, `revise`, `refine` | `src(list): refine script filter matching` |
| Tests | `add`, `cover`, `extend` | `test(lookup): cover empty-registry case` |
| Documentation | `document`, `clarify` | `docs(api): document prune_plots! return value` |
| Refactor or rename | `refactor`, `rename`, `reorganize` | `src(registry): rename internal read helper` |
| Release | `bump`, `release` | `release(v0.1.1): bump patch for prune fix` |
| CI or tooling | `add`, `update`, `harden` | `ci(docs): update deploy workflow permissions` |

### AI Attribution

Based on the [Linux Kernel AI Coding Assistants](https://docs.kernel.org/process/coding-assistants.html) guidelines.

#### Format

```
Assisted-by: AGENT_NAME:MODEL_NAME
```

#### Rules

- AI tools **must not** add `Signed-off-by` tags; only humans can legally certify the Developer Certificate of Origin.
- The human committer is responsible for reviewing all AI-generated content and taking full responsibility for the contribution.
- When multiple AI tools assisted, use one `Assisted-by` line per tool.
- The `Co-authored-by` trailer is **prohibited** for AI attribution.

#### Canonical Agent Names

`AGENT_NAME` must exactly match one of the following entries:

| AGENT_NAME | Description |
|------------|-------------|
| `ClaudeCode` | Anthropic Claude |
| `QwenCode` | Alibaba Qwen Code |
| `GitHub-Copilot` | GitHub Copilot |
| `OpenCode` | OpenCode CLI |
| `Codex` | OpenAI Codex |

To add a new agent, append a row to this table in `CONTRIBUTING.md`.

#### Canonical Model Names

`MODEL_NAME` should be lowercase and may include version numbers or descriptors to specify the exact model used, e.g., `gemini-3.1-pro-preview`, `glm-5.1`, `claude-opus-4.6`.

#### Examples

```
src(prune): add prune_plots! for stale entries

- Registries accumulated entries whose source scripts were
  deleted, leaving no way to detect orphaned plot files
- Pruning must report the orphaned outputs so they can be
  removed manually

Assisted-by: ClaudeCode:claude-opus-4.6
```

```
docs(api): document lookup_plot return contract

- The not-found case returns an all-empty NamedTuple that
  callers were handling inconsistently
- The API reference must spell out this behaviour so readers
  avoid ad-hoc emptiness checks

Assisted-by: GitHub-Copilot:claude-opus-4.8
```

```
src&test(registry): normalize non-conformant entries

- Malformed TOML entries could surface to callers instead of
  being skipped and rewritten canonically
- Normalization needs regression coverage so future refactors
  keep dropping only the invalid keys

Assisted-by: Codex:gpt-5.5
```
