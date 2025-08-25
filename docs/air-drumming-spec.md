# Air-Drumming Spec (Arducam HQ)

## Camera
- 720p@120fps preferred, 1080p@60fps acceptable.
- Fixed exposure/WB; short shutter.

## Pipeline
1. libcamera capture → timestamp frames.
2. Hailo palm detector + hand landmarks (INT8).
3. Kinematic filters (One Euro + Kalman).
4. Strike detection with predictive timing and debounce.
5. Map to MIDI/engine hits with velocity curves.

## Zones
- 7–9 zones default; on-screen overlay for calibration.
