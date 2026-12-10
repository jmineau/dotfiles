# NNN: title

- Status: proposed
- Date: YYYY-MM-DD
- Kind: design | review | decisions | task | measurements
- GitHub: #N, or none yet
- Follows: NNN, or none

<!--
Copy this file to dev/plans/NNN__<project>__short_slug.md, numbered after
the highest plan in dev/plans/ and dev/archive/plans/. A plan is for work
that needs James's agreement first or spans several sessions or PRs.
Status moves proposed -> decided -> in progress -> done, or ends as
"superseded by NNN" or "rejected". Only James moves a plan to decided.
When it is done, move what it settled into dev/decisions.md, add a
closing line to the log, and move the file to dev/archive/plans/.
-->

## For James

What James reads before anything is built. Keep it to about fifteen
lines, in plain words, with the rule first and then an example.

- What changes for someone using the project, with a short example.
- Each decision he needs to make, one line each, with the recommended
  option first.
- Anything this would reopen, with its flip count from `dev/decisions.md`.

## Decisions

Empty until James decides. Then one line per decision, with the date, in
his words where he changed the shape. Settled design questions also go in
`dev/decisions.md`.

## Work

The PRs or steps in order. For each one: what it changes, and which slow
suites it needs.

- [ ] Step one

## Details

Written for agents: evidence, measurements, alternatives considered, and
file-level notes. As long as it needs to be.

## Log

- YYYY-MM-DD: proposed.
