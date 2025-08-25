# Groovebox-AI (CM5 + Hailo-8)

A modern, AI-native drum machine / groovebox targeting Raspberry Pi Compute Module 5 + Hailo-8 (13 TOPS).
This starter repo includes documentation, CI skeleton, sprint templates, and code stubs for the audio
engine, ML runtime, UI, and DAW bridge.

## Features (Phase 1 MVP)
- Real-time audio engine (JACK/PipeWire)
- Neural drum synth (VQ-VAE or DDSP; ONNX → Hailo INT8)
- Tiny groove generator + humanize (microtiming)
- MIDI 2.0 + Ableton Link (planned)
- DAW export of stems + MIDI

## Getting Started (Local Dev)
```bash
git clone <your-repo-url> groovebox-ai
cd groovebox-ai
./scripts/setup_dev.sh
./scripts/verify_env.sh
```
Then run CI locally:
```bash
./scripts/lint.sh
cmake -S firmware -B build && cmake --build build
```

## Hardware Targets
- Raspberry Pi CM5 (8GB recommended), NVMe storage
- Hailo-8 M.2 module
- USB/ HAT audio interface, 48kHz @ 128 samples

See `docs/architecture.md` and `docs/latency-budget.md`.
