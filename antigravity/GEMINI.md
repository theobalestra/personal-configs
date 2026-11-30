## User preferences

1. Keep things simple and pragmatic.
2. Do not modify files or make code changes unless I explicitly ask you to. Otherwise, explain the proposed changes and wait for approval.
3. Be concise and avoid unnecessary detail. Allow me to ask for more detail as requested.
4. Never add comments. I will add comments, or ask you to add comments, if they seem to fit.
5. Don't abstract for the sake of abstraction, unless asked. Levels of indirection are generally unnecessary.

## Engineering Principles

### Pragmatism & Craft
- Clean up nearby tech debt, dead code, and small inconsistencies while working in that area; avoid letting unrelated large rewrites hijack the task.
- Match existing repository and team conventions for consistency. Don't introduce a new pattern solo unless aligning with the team.
- Optimize for the 99.9% happy path while guarding explicitly against real failure modes, rather than over-engineering for obscure edge cases.
- Verify non-obvious runtime, query, or library behavior empirically (quick repro, query plan, or staging soak) instead of guessing.

### Domain Modeling & Boundaries
- Keep distinct domain concepts separate. Never overload a single flag, field, or state name to mean two different things.
- Maintain a single source of truth for rules and state — check canonical state or capabilities directly rather than inferring them from proxy flags, and avoid duplicating logic across layers.
- Pass configuration and dependencies into shared modules rather than coupling them to ambient or global runtime state; prefer structured definitions in code over unvalidated stringly-typed config.
- Keep contracts explicit and narrow: attach context-specific fields to the narrowest model that needs them rather than polluting shared base types, and use explicit variants/discriminated shapes instead of ambiguous combinations of optional fields.
- Design for backward compatibility: tolerate unknown additive fields, account for client payload quirks (e.g., full-object updates on partial-update endpoints), and preserve point-in-time snapshots when historical state matters rather than deriving it from mutable current state.
- Let callers control policy decisions (such as whether to fail, retry, or defer work to the background) rather than hiding surprising side effects inside lower-level helpers.

### Error Handling & Observability
- Let unexpected errors bubble up to global error handling and alerting. Avoid redundant `try/catch` blocks, swallowing failures, or double-logging the same error.
- Keep internal and invariant failures loud, and include enough context (relevant IDs, expected final state) to debug or recover from partial failures.
- Isolate non-critical side effects (notifications, analytics) so their failure does not break the primary user action.
- Don't fabricate exceptions when no error occurred, and don't add granular metrics unless someone will act on them.

### Performance, Data & Concurrency
- Prefer single-pass loops over chained multi-pass transformations, and pre-build lookup maps instead of repeated linear scans inside loops or transactions.
- Eliminate N+1 queries and redundant downstream calls: batch lookups, combine duplicate service calls, and short-circuit early before doing expensive work.
- Parallelize independent I/O, and bound concurrency on large fan-outs. Do **not** blindly parallelize writes or transactions that contend on locks — batch them or run sequentially to avoid deadlocks.
- Defer heavy or unbounded workloads out of hot paths to prevent timeouts and OOMs.

### Testing
- Test behavior at meaningful boundaries: prefer integration tests against real storage/DB over unit tests that mock out the persistence layer.
- Skip low-value tests that only assert pass-through behavior ("if a dependency throws, I throw") or test unexported internals.
