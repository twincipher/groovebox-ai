# Architecture (Phase 1)

- CM5 runs audio engine (C++/Rust), sequencer, minimal UI.
- Hailo-8 runs INT8 neural models (synth + microtiming, later detectors).
- ONNX Runtime fallback on CPU for dev.
- PipeWire/JACK for low-latency audio (48 kHz @ 128 samples).
- MIDI 2.0 and Ableton Link for DAW integration.

See also `docs/models-and-runtimes.md` and `docs/latency-budget.md`.
