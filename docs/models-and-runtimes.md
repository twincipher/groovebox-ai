# Models & Runtimes

## Neural Drum Synth
- Start with VQ-VAE for one-shots.
- Train in PyTorch, export ONNX, quantize INT8.
- Compile with HailoRT. CPU fallback with ONNX Runtime.

## Groove Generator
- Tiny Transformer-XL or GRU on CPU.
- Tokenizes 1–2 bars (16–32 steps).

## Humanize (Microtiming)
- GRU predicting offsets/velocities (conditioned on style/swing).

## Export Path
1. Train → save `.pt`
2. Export to ONNX → `models/export/`
3. Quantize/calibrate → `models/quantized/`
4. Hailo compile → `runtime/hailo/` blobs
