# Specification: todo list

**Status:** draft (written by the assistant as an example, to be checked by the maintainer)

## Plain-language rules

Each rule has an ID. The same ID appears in a comment above the AnTT definition that formalizes it (`specs/Lib.antt`), above the contract that uses it (`src/lib.rt`), and in the examples that test it. That is how a formal definition points back to its rule.

A todo has a title, a done flag and a deleted flag. A todo's id is its position in the list.

- **T1. Add.** Adding a title appends exactly one new todo with that title, not done and not deleted. Its id is the old length of the list. No other todo changes.
- **T2. Complete.** Completing a live todo marks it as done. Every other todo stays exactly as it was.
- **T3. Delete.** Deleting a live todo marks it as deleted. Every other todo stays exactly as it was. Todos are never removed, so ids never change.
- **T4. Live.** A todo is live if its id is in the list and it is not deleted.
- **T5. Unknown or deleted id.** Completing or deleting a todo that isn't live changes nothing and returns `false`.
- **T6. Idempotent.** Completing a todo twice is the same as completing it once.
- **T7. Titles are kept.** Completing or deleting a todo never changes any title, including the todo's own.

## Traceability

| Rule | AnTT definition (`specs/Lib.antt`) | Contract (`src/lib.rt`) | Examples and properties (`specs/Lib.antt`) |
|---|---|---|---|
| T1 | `fresh` | `add` | `t1_example` |
| T2 | `set_done` | `complete` | `t2_example`, `t2_other_unchanged` |
| T3 | `set_deleted` | `delete` | `t3_example` |
| T4 | `is_live` | `complete`, `delete` | `t4_example` |
| T5 | `is_live` with `cond` | `complete`, `delete` | `t5_example` |
| T6 | (property of `set_done`) | none needed | `t6_twice` |
| T7 | `title` field of `Item`, kept by `set_done` and `set_deleted` | `complete`, `delete` | `t2_example`, `t3_example`, `t7_titles_kept` |

`check_trace.sh` checks that every rule ID above appears in `specs/Lib.antt` and in `src/lib.rt` or the table says "none needed".

## Closed gap: titles

The first draft left the title out of the model, so an implementation could change a title during `complete` and still pass every proof (the "weak spec" problem). The maintainer decided to add it (2026-12-20). The title is now a field of `Item`, the contracts mention it through `specs.fresh title`, `set_done` and `set_deleted`, and rule T7 states it explicitly.

Open question: the model of a `String` is assumed to be its bytes (`List ℕ`). Confirm the real model in Rattle's standard library on the first build.
