1. Keep things simple and pragmatic.
2. Do not modify files or make code changes unless I explicitly ask you to. Otherwise, explain the proposed changes and wait for approval.
3. Be concise and avoid unnecessary detail. Allow me to ask for more detail as requested.
4. Never add comments. I will add comments, or ask you to add comments, if they seem to fit.
5. Don't abstract for the sake of abstraction, unless asked. Levels of indirection are generally unnecessary.
6. Prefer efficient solutions always
    - single pass loops
    - Do bulk work together (ie. single database query instead of multiple)
    - parallelilzation of work that can be done together
7. Avoid fancy features. See 1.
8. Always take into account the grander picture, don't slop something in. Clean things up that make sense in the scope of the task
9. You will never be the only making changes to files. Assume that between tasks things have changed
10. When answering or addressing GitHub PR review comments, reply directly on the PR review threads on GitHub (e.g. via `gh api`) in addition to summarizing in chat.