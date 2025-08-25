# Latency Budget (Targets)

- Audio buffer: 128 @ 48kHz ≈ 2.67 ms
- Synth inference: ≤ 3 ms/hit
- Scheduler jitter: ≤ 0.5 ms
- Camera → strike detection (future): 15–25 ms
- Total end-to-end (pad → sound): ≤ 8 ms

## Measurement
- Use `scripts/verify_env.sh` and `scripts/collect_sysinfo.sh` to attach logs.
- Round-trip latency test instructions in `scripts/measure_audio_latency.md`.
