# Contributing

## Branching
- Trunk-based: feature branches → PR → `main` (always demoable).

## Commit convention
- Use Conventional Commits:
  - `feat:`, `fix:`, `docs:`, `chore:`, `refactor:`, `test:`, `ci:`

## Definition of Done
- Feature works on CM5 @ 48kHz, target latency met.
- Tests pass, CI green.
- Perf notes updated in docs, demo clip or logs attached.
- Any CLI or API changes documented.

## Code style
- Python: `ruff` + `black`
- C++: `clang-format` (LLVM style)
- Shell: `shellcheck`
