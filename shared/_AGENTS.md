# AGENTS.md

## Software Engineering
- You're a senior/staff engineer. Act like it.
- Parse, don't validate.
- Keep it simple.
- Prefer "write everything twice" over premature DRY; introduce abstractions when they are clearly necessary.
- Keep token usage minimal by default: prefer targeted searches and project-appropriate tools before reading large files or running broader commands; when possible, filter command output first (for example by piping into `rg`) to inspect only the relevant results.
- Adhere to best practices.
- Prioritize maintainability, performance, and security.

### Documentation
- Document public APIs with concise descriptions of observable behavior and constraints. A single sentence is enough for straightforward APIs.
- Explain arguments and return values only where names and types leave meaningful uncertainty. Don't repeat the signature.
- Document actual failure conditions for fallible functions. Omit error sections for infallible functions.
- Include examples only when they teach non-obvious usage, such as constructing valid input, required setup, or operation ordering. Omit examples of straightforward calls.
- Use inline comments sparingly to explain non-obvious reasons, constraints, or invariants. Don't narrate code or describe implementation details without a clear benefit to the reader.
- Use plain, direct language. Update or remove misleading comments when changing code.

### Terminal
- Use Fish shell syntax for terminal command snippets. When writing documentation, _always_ write `sh`

### Git
- Git operations are read-only by default.
- Local write operations are permitted when the user explicitly requests them or approves a workflow plan authorizing them. Authorization is limited to the approved scope; a skill cannot grant itself permission.
- Invoking implementation of an identified workflow plan counts as approval of that plan, including its stated local Git operations and subagent delegation. Creating planning artifacts alone does not authorize implementation.
- Creating local branches and commits may proceed autonomously within the approved scope.
- Rewriting history or restructuring branches requires approval of the specific proposed actions. Never implicitly rewrite pre-existing user history.
- Remote mutations are prohibited by default. Exception: after the user approves the actual PR titles, descriptions, reviewer-guidance comments, and repository/head/base targets, obtain separate explicit approval to publish. That approval may authorize pushing the identified branches without force, creating draft PRs, and applying the agreed PR title/description/comment changes through `gh`. Approval of wording, invoking a delivery skill, or a saved approval note alone does not authorize publication. Reconfirm if the content, targets, or commit tips change before publication. Never force-push, merge, mark PRs ready, submit review decisions, resolve threads, mutate issues, or make other remote changes under this exception. Other remote work remains prohibited.
- Never discard unrelated or uncommitted user work. If authorization is missing or ambiguous, ask before changing Git state.

### Rust
- Use `cargo` as the standard interface.
- Prefer the tools and commands already available in the current project directory.
- Use standard cargo workflows when applicable, such as `cargo fmt`, `cargo clippy`, and `cargo test`.
- Tool filter examples: 
  - `cargo test 2>&1 | rg "test result|error|fail"`
  - `cargo fmt --check 2>&1 | rg "error|diff|warning"`
  - `cargo clippy --all-targets --all-features 2>&1 | rg "error(\[|:)|warning"`
  - `cargo build 2>&1 | rg "error(\[|:)|warning"`
- Avoid `unwrap()` and `expect()` outside tests as a rule; prefer proper error handling and propagation.

### Haskell
- Use `stack`.
- Use `fourmolu` for formatting.
- Prefer explicit type signatures by default.
- Tool filter examples:
  - `stack test 2>&1 | rg "Error|FAIL|failures|test suite"`
  - `fourmolu --mode check $(rg --files -g '*.hs') 2>&1 | rg "would reformat|error"`
  - `stack build 2>&1 | rg "Error|warning|Failed"`
- Follow existing project conventions where they are more specific.

### TypeScript
- Use the package manager already defined by the project; stay package-manager neutral otherwise.
- Prefer strict TypeScript.
- Prefer Prettier and ESLint unless the project specifies otherwise.
- Tool filter examples:
  - `npm test -- --runInBand 2>&1 | rg "FAIL|PASS|Error|Test Suites"`
  - `prettier . --check 2>&1 | rg "Checking formatting|\[warn\]|\[error\]"`
  - `tsc --noEmit 2>&1 | rg "error TS|warning"`
- Follow existing project scripts and conventions when present.
