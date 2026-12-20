## 5.0.0

**Breaking changes**

- `child` is now required in `GlassContainer`, `GlassContainer.clearGlass` and `GlassContainer.frostedGlass`
- `GlassContainer` no longer exposes `height` and `width` fields. They are still constructor arguments and are combined into `constraints`
- `GlassContainer` now paints across the full size its parent gives it, like `Container`. Under tight constraints (for example the cross axis of a `ListView` or a stretched `Column`) `width`/`height` are overridden by the parent. Wrap it in `Center` or `Align` to keep the old look

**Changes**

- Rework `GlassContainer` layout so it behaves like a regular `Container` (works with `Expanded`, `Flexible`, `FittedBox`, `IntrinsicWidth`/`IntrinsicHeight` and tight/loose constraints)
- Add `constraints` parameter to `GlassContainer`
- Render frosted noise with a GPU fragment shader instead of the noise image
- Add `GlassContainer.warmUp()` to preload the noise shader and avoid the fade-in on first render
- Add deprecated `GlassContainerLegacy`, the previous Stack-based implementation, as a fallback
- Add comprehensive samples to the example app
- Expand widget and unit tests

## 4.0.2

- Fix for inconsistent `borderRadius` handling
- Update deps to support Flutter 3.35.0
- Fix gradient border impeller bug

## 4.0.1

- Upgrade lint pkg to v4.0.0
- Fix lint issues

## 4.0.0

- Make `height` and `width` properties non required in `GlassContainer`
- `GlassContainer` now takes 'boxShadow' as a parameter to customize the shadow instead of `shadowColor` and `elevation`
- Add example to demonstrate the usage of `GlassContainer` in `ListView`

## 3.0.0

- Update minimum supported SDK version to Flutter 3.0/Dart 3.0

## 2.0.1

- Resolve unwanted centering of `GlassContainer`.

## 2.0.0

- Migrate to stable null safety

## 2.0.0-nullsafety.1

- Migrate to sound null safety
- Add TransformAlignment property to GlassContainer

## 1.0.2

- Web Support
- Minor Bug Fixes

## 1.0.1

- Initial release
