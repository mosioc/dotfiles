# Design patterns in practice

Use the [working agreements](../AGENTS.md) to choose a design. Start with
one concrete input, the public result and what survives a failure. These
examples use fictional tools so the decisions can travel between projects.

## Apply a rule at every entry point

**Named predicate and projection.** A package index offers a search result
and a direct download. A maintainer can withdraw a package after a search.
The download handler should resolve the package again and apply the same
visibility rule as search. Return only fields the caller may see.

- Give the visibility predicate a single owner. Keep the search ranking
  independent from download authorization.
- Test a successful search followed by withdrawal and a fetch using the old
  link. Verify the caller loses access even if a cached result still exists.
- When a release requires approval, store the approved revision explicitly.
  Verify that editing the draft preserves the last approved result.

## Make retries and concurrency explicit

**Idempotent operation.** A CLI submits a print job. The database commits
and the connection drops before the CLI receives the receipt. A retry with
the same operation key should return the original receipt.

1. Scope the key to the authenticated caller and operation. Compare a
   fingerprint of the normalized inputs on reuse.
2. Make uniqueness a storage constraint. Commit the job and its receipt in
   one transaction. On conflict, check the stored fingerprint before replaying.
3. Test two concurrent requests, a lost response, the same key with changed
   input and another caller using the same key. Check both responses and the
   number of durable jobs. Keep device delivery as a separate decision.

**Versioned update.** Two operators edit the same saved filter. Each write
carries the version the operator read. Use a conditional update that advances
the version only on a match. If two clients create the first version at once,
a unique key decides the winner. A row lock alone cannot protect an absent
row. Test both races and check the losing caller receives a conflict.

## Put translation and construction at the boundary

**Adapter.** A parser includes raw user input in its exception. Map known
parse failures to a stable public error, keep sensitive input out of logs,
and let the regular handler process unrelated failures. Test with a unique
sentinel in malformed input and verify the public response and logs omit it.

**Factory and dependency injection.** A component needs a positive integer
limit. Parse the environment once when constructing the component, check its
bounds and pass the resulting value to the operation. Test a missing value,
an invalid value and an explicit override. A plain function is sufficient
when construction has one step.

## Decide when to introduce a pattern

| Decision | Trigger and verification |
| --- | --- |
| Strategy | Two interchangeable policies need the same operation. Run shared contract checks against both, including error behavior. |
| Builder | Construction has ordered stages or incompatible options. Show how a typed options object would allow invalid states. |
| Facade or application service | Multiple callers repeat a sequence. Give the owner one operation and test its partial failures. |
| Decorator | Several operations need the same timing or tracing behavior. Check existing middleware and preserve errors and return values. |
| Repository | Queries must share a storage invariant. Name the affected operation and exercise it against the actual data store. |
| Specification | Several callers combine eligibility predicates. Start with named functions and check combinations at the boundary. |
| State machine | Legal actions depend on previous state. List valid and invalid transitions and the effects of each. |
| Command | A request needs independent dispatch, audit or replay. Define its input, identity and retry outcome. |
| Observer or pub/sub | Independent listeners need to react to a change. Specify ordering, missed events and duplicate handling. |
| Ports and adapters | A dependency forces vendor-specific decisions into the core. Define the capability the caller needs and test each adapter against it. |
| Transactional outbox | A database write must reliably trigger delivery. Persist the event in the same transaction and check duplicate delivery. |
| Saga | Independent systems require recovery after partial success. Document a resume or compensation step for each effect. |
| Cache-aside | A measured read exceeds its budget. Define how old a result may be and test invalidation after a write and fallback on cache failure. |

Choose one local transaction when it covers all effects. For a proposal to
split a service, maintain separate read and write models, or replay state
from events, document operational costs, consistency, migration and recovery.
Record the decision and a test that would expose a violated assumption.
