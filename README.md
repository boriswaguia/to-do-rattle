# to-do-rattle

A tiny todo list written in Rattle, to show how a plain-language spec, a formal spec, contracts, code and proofs fit together.

> **Not yet compiled.** The code follows the syntax in Rattle's guide, but it hasn't been built. Names marked `check` must be confirmed on the first build.

| File | What it is | Who owns it |
|---|---|---|
| `specs/README.md` | Plain-language rules T1–T7 and the traceability table | Maintainer |
| `specs/Lib.antt` | Formal definitions, examples and properties, each tagged with its rule ID | Maintainer (AI may draft) |
| `src/lib.rt` | The code, with contracts tagged with rule IDs | Contracts: maintainer. Bodies: AI may write |
| `proofs/Lib.antt` | Proofs the default tactic can't find | AI may write; the checker accepts or rejects |
| `BUILD.bazel` | The crate's build rule | |
| `check_trace.sh` | Checks that every rule ID appears in the spec and the code | |

## Running

The traceability check needs only a POSIX shell:

```sh
./check_trace.sh
```

It prints one line per rule and exits with 1 if a rule is missing from the spec or the code.

Building the crate needs the Rattle toolchain and a Bazel workspace that provides `@rattle`. Neither is set up in this repository yet.

## Working rules

Spec before code. The spec and the implementation are written in separate sessions. This first version breaks that rule on purpose: it's an example to review, not a real build.
