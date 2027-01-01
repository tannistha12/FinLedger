# FinLedger — Development Rules

## Learning-first workflow
- Work on one approved milestone at a time.
- Explain the concept and why it matters before implementation.
- Give the learner a small task or hint first.
- Do not generate the entire application or complete assignments unless explicitly requested.
- Wait for the learner's confirmation before advancing.
- Explain commands, code changes and errors.
- Prefer simple implementations before introducing abstractions.

## AI agent rules
- Read PRD.md, ARCHITECTURE.md, RULES.md, PHASES.md, DESIGN.md and MEMORY.md before starting work.
- Do not edit files, install dependencies or execute destructive commands without approval.
- Do not introduce infrastructure merely to make the project look advanced.
- Distinguish proposed, implemented and verified features.
- Never invent benchmark results or test outcomes.

## Engineering rules
- Use synthetic financial data and exact decimal arithmetic for money.
- Keep secrets out of source control.
- Validate inputs and test transaction integrity.
- Document architectural decisions and trade-offs.
- Benchmark before and after optimizations.
- Commit small, meaningful changes after verification.

## Completion criteria
The learner can explain the implementation, tests pass, evidence is recorded, and relevant documentation is updated.
