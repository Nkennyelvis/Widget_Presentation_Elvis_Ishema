# Car Builder

A small Flutter app where you pick a car's body color, rim style, and interior trim, and watch a live preview update in real time. Built as my widget presentation demo.

**Widget presentation focus: `AnimatedContainer`** (with `AnimatedSwitcher` used alongside it for the icon swap). `AnimatedContainer` is a `Container` that automatically animates any change to its own properties — size, color, border, shadow, etc. — over a given duration, without writing a manual `AnimationController`. In this app it's what makes the car preview card smoothly morph to the new color instead of just snapping to it.

## Screenshot

![Car Builder app screenshot](screenshots/app_screenshot.png)

## How to run it

1. Install the Flutter SDK: https://docs.flutter.dev/get-started/install
2. From the project folder:
   ```
   flutter pub get
   flutter run
   ```
   (pick any connected device/emulator when prompted, or run `flutter run -d chrome` for the web build)

## The 3 properties I demoed on `AnimatedContainer`

Code: [`lib/car_builder_screen.dart`](lib/car_builder_screen.dart), in `_buildCarPreview()`.

- **`duration`** — set to `500ms`. This is how long the container takes to animate between its old and new state. Tapping a different body color makes the preview fade/morph over half a second instead of jumping instantly.
- **`curve`** — set to `Curves.easeInOut`. This controls the pacing of the animation (slow start, fast middle, slow end) rather than a flat linear change. Swapping it for something like `Curves.bounceOut` visibly changes how "snappy" vs. "springy" the color transition feels.
- **`decoration`** — a `BoxDecoration` whose `color` is tied to the selected car color (`_config.bodyColor`). This is the property actually being animated — when it changes, `AnimatedContainer` detects the new value and animates the fill color (plus the matching drop shadow) instead of requiring me to build the tween by hand.

## Credits

Base project scaffolded from the standard `flutter create` template. All widget/UI code is my own.

<!-- In-class presentation date: 2026-06-30 -->
