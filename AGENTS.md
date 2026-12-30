# Working agreements

## Before editing

- Check the current branch and working tree. Preserve local edits and untracked
  files. Read the instructions that apply to the files you will change.
- Find the requirement, user-visible outcome and acceptance criteria. Follow
  current decisions and flag conflicts with older proposals or examples.
- Trace a real caller through the entry point, the rule it invokes and the
  resulting state. Check the failure path and relevant tests too.
- Check installed versions, manifests, lockfiles and available commands before
  choosing APIs or suggesting setup steps.

## Design and patterns

- **KISS** — Write down the direct solution and its error paths first. Prefer
  the one a maintainer can trace end to end while meeting the requirements.
- **YAGNI** — Require a present caller or an accepted compatibility constraint
  for each dependency, abstraction, feature flag or extension point.
- **DRY and the rule of three** — Give a shared policy one owner. Ask whether
  changing one occurrence must change every other occurrence. Revisit similar
  code on its third use. Centralize a safety invariant as soon as drift can
  break it.
- **SOLID** — Keep one reason to change per module. Extend a stable contract
  when variants recur. Check substitutability with the same success, failure
  and side-effect tests. Give each caller a focused interface and keep
  external dependencies behind contracts the caller can express.
- **Law of Demeter and Tell, Don't Ask** — Have the owner decide whether a
  transition is legal. Return narrow views for display. Keep dependencies
  acyclic and choose composition for independent behaviors.
- **Command–query separation** — Make writes visible at the call site.
  A read should have predictable effects. Identify which record is authoritative
  and when copies become stale.
- **Performance** — Measure a bottleneck before adding caching, batching or
  parallelism. Set a target and check the result against it.
- **Boy Scout rule** — Improve nearby code when it clarifies the requested
  change and keeps review focused.

Apply SOLID to a change by asking five questions.

| Principle | Review question |
| --- | --- |
| Single responsibility | Which independent decisions could force this module to change? |
| Open/closed | Can a new supported variant fit the established contract safely? |
| Liskov substitution | Can every implementation satisfy the caller's success and error expectations? |
| Interface segregation | Can a read-only consumer use a smaller interface? |
| Dependency inversion | Can the policy describe what it needs without exposing a vendor's types? |

When principles compete, apply the following checks.

1. Protect permissions, stored data and recovery paths across all affected
   callers. A small patch can require a change in several modules.
2. Keep separate policies independent even when their code looks the same.
   Share the mechanism when it has a stable contract.
3. Prefer a direct operation if the proposed layer simply forwards arguments.
   Describe the concrete failure, variation or shared decision it handles.
4. Use the repository's established vocabulary and conventions. Scope a
   migration when a verified defect or accepted decision requires one.

For a pattern choice, trace a real caller, identify the rule and compare the
simplest alternative. When available, use the
project's `docs/design-patterns.md` to check the trade-offs.

For a consequential decision, record the problem, alternatives, rationale,
trade-offs, validation and rollback in the project's decision records. Ask
the owner before committing to an unresolved choice with lasting impact.

## Correctness and privacy

- Validate external input at the boundary. Derive identity from a verified
  session and enforce permissions at the protected operation.
- Define the authoritative record, its valid states and the data each caller
  can see. Use transactions, constraints or conditional writes to protect
  related changes under concurrency.
- Trace a retry after a lost response. Define how to recognize completed work,
  prevent duplicate effects and recover after partial failure. Distinguish a
  rejected request from a temporary service failure.
- Check existing consumers, stored data and in-flight work. Plan compatible
  rollout and recovery steps for contract and schema changes.
- Keep diagnostics useful with redacted examples. Keep credentials, trust
  decisions, identifying data and operational details private. For public
  dotfiles, start with an empty file and add each portable setting deliberately.
  Inspect the entire diff, including new files and generated content.

## Implementation and delivery

- Use names that explain behavior. Document public constraints, failures and
  side effects. Explain non-obvious timing, units, cleanup and fixture choices
  near the code that depends on them.
- For UI work, keep strings translatable and test keyboard use, contrast,
  small screens and supported reading directions. Check mixed-direction text
  and preserve the orientation of logos and photos.
- Capture existing behavior before a risky refactor. Reproduce defects and
  add a regression check when existing coverage misses the case. Assert what
  a caller can observe, including failure and retry outcomes.
- Run the relevant formatting, lint, type, build and behavior checks. Check
  documentation links and commands. For shell changes, use an isolated home,
  test startup with optional tools present and absent, and try a second load.
- Use focused branches, preserve commit signing and follow the repository's
  review process. Keep publication, merges and deployment within the user's
  authorization. Check the exact revision and its CI and review state before
  merging. Report changed behavior, verification results and remaining gaps.
