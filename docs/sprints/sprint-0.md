# Sprint 0 — Foundations

## Goals
- CM5 OS image + low-latency tuning.
- PipeWire/JACK configured.
- Hailo-8 driver + HailoRT sample inference.
- Repo bootstrapped; CI green.

## Issues to Create
- [ ] Base image build script (#)
- [ ] JACK/PipeWire config & xrun monitor (#)
- [ ] HailoRT install & test model compile (#)
- [ ] Repo scaffolding & initial push (#)
- [ ] CI pipeline green on PR (#)

## Acceptance Criteria
- `./scripts/setup_dev.sh` runs without error on dev host.
- `./scripts/verify_env.sh` prints expected versions.
- CI passes on GitHub for an empty change PR.
