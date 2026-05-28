# Color Mixer Studio

A Flutter application that lets you mix RGB colors interactively using sliders, save favorite colors, and apply presets — displaying a live color preview with hex and RGB values.

## Features

- **RGB Sliders** — Adjust Red, Green, and Blue channels (0–255) independently
- **Live Color Preview** — A color swatch updates in real time showing the hex code and RGB values
- **Preset Colors** — One-tap presets for common colors (Red, Green, Blue, Orange, Purple, Teal, Black, White)
- **Save Favorites** — Save any mixed color to a personal favorites palette
- **Favorites Grid** — Tap any saved color to restore its RGB values instantly

## App Structure

```
lib/
└── main.dart          # Entry point + all UI and logic
    ├── ColorMixerApp  # MaterialApp root widget
    └── MixerScreen    # Stateful screen with sliders, preview, presets & favorites
```

## Getting Started

```bash
flutter pub get
flutter run
```

## Tech Stack

- Flutter (Material 3)
- Dart SDK ^3.9.2
- No third-party packages — pure Flutter/Dart

## Assignment

**Course:** Cross-Platform Mobile Application Development (CPMAD)  
**Student:** Shaik Shafi
