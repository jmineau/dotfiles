---
name: improve-docs
description: Improve a repo's documentation with restraint - README, docs/ pages, docstrings, agent guides. Fix what is wrong, cut what is stale, add only what a reader needs and cannot get from the code. Use when asked to "improve the docs", "audit the docs", "clean up the README" or "update the docstrings".
---

# Improve documentation

The goal is better docs, not more docs. A pass succeeds when a reader gets
what they need faster. Cutting, merging, reordering or rewriting counts as
much as adding, and changing nothing is a valid result.

Prose follows "Writing as James" in the global `AGENTS.md`. The idea for this
skill comes from Ben Fasoli's `improve-docs`; the text is James's own.

## Before you write

1. Read the docs and the code they describe. Every claim you keep or add must
   match the code as it is now.
2. Name the reader of each file: someone installing the package, someone
   calling a function, a contributor, an agent. Write for what that reader
   needs next.
3. Read the repo's own guide for its docstring style and doc layout, and
   follow it.

## What belongs in docs

Only what a reader needs and cannot easily get from the code:

- the contract: how to call it, what comes back, what can go wrong
- the intent, and any "why" that is not obvious
- what bites: units, coordinate conventions, time zones, assumptions about
  input data, known limits

Leave out what a signature already says, anything that narrates the code line
by line, and plans for the future.

## How to write it

- **Describe behaviour, not internals.** "Reads the footprint files and
  returns one array per receptor" outlasts a description of the loop that
  does it. If a sentence would need editing after every refactor, raise its
  level or drop it.
- **Claim only what the code does.** Don't generalize from one case.
- **Smallest change that helps.** Fix a doc in place before restructuring it.
  If a doc exists only to explain a confusing inconsistency in the code, the
  inconsistency is the bug: say so to James rather than documenting it better.
- **Order by what the reader needs first.** A README: what it is and the
  problem it solves, how to install, a short working example, then deeper
  context.
- **Put docs next to what they describe.** Keep one source for each fact and
  point to it from elsewhere.
- **Repetition that helps a reader stays.** A quickstart may repeat a flag
  that the reference also lists.
- **A short example beats a paragraph.** Make sure it runs.

## Docstrings

- Public functions and classes only. No docstring just to have one.
- First line: one sentence saying what it does.
- Parameters: meaning and units, and how to choose a value. Don't repeat the
  type.
- List the exceptions a caller would reasonably handle, and what triggers
  each.

## Agent guides (`AGENTS.md`)

Short and high-signal: invariants, decisions and gotchas. Remove anything the
code now contradicts. Don't restate the README.

## Rules for a pass

- Docs only: no code changes, no reformatting.
- If a doc is wrong, fix or delete it. Don't add a correction on top.
- Merge overlapping docs rather than adding another.
- Leave `TODO(docs):` where you cannot verify a claim. Don't invent one.
- Report what you changed, what you cut, and what you could not verify.
