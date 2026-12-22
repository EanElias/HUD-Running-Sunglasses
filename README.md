# Smart Sunglasses

This repository separates the Smart Sunglasses work into branches:

- `hardware` - sunglasses hardware design, testing, and embedded code.
- `app` - the Flutter Smart Sunglasses App, in `App/sunglasses_app`.
- `main` - the existing default branch, kept unchanged for compatibility.

## App branch

Switch to `app`, then run the Flutter project from `App/sunglasses_app`:

```powershell
cd App\sunglasses_app
flutter pub get
flutter run
```

## Hardware branch

Switch to `hardware` for the sunglasses hardware materials and firmware. Existing hardware files and history are preserved from `main`.

The `app` branch keeps the Flutter project and app materials under `App/`; the `Sunglasses/` hardware tree is maintained on `hardware`.
