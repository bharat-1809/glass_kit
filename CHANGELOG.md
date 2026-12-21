## 5.0.0

- Rebuild `GlassContainer` for performance. It no longer uses a `Stack` or `LayoutBuilder`, and frosted glass is drawn by a GPU shader instead of a noise image
- Frosted `GlassContainer` builds about half the widgets: 14 elements and 9 render objects vs 26 and 20 in 4.x
- About 2x less build, layout and paint work per frame: 1.6 ms vs 3.1 ms for 30 frosted containers in a widget test
- Frosted glass no longer uses image memory. 4.x decoded a separate copy of the noise image for every container size (854 KB for 7 sizes in a widget test). 5.0.0 uses none
- Add `GlassContainer.warmUp()` to load the shader before the first frame, so frosted glass shows up without a fade in
- `GlassContainer` now lays out like a regular `Container`. It works with `Expanded`, `Flexible`, `FittedBox`, `IntrinsicWidth`, `IntrinsicHeight` and tight or loose constraints
- Add `constraints` parameter to `GlassContainer`
- Breaking: `GlassContainer` now fills the space its parent gives it, like `Container`. In a vertical `ListView` or a stretched `Column` the glass takes the full width even when `width` is set. Wrap it in `Center` or `Align` to keep the 4.x look
- Breaking: `child` is now required in `GlassContainer`, `GlassContainer.clearGlass` and `GlassContainer.frostedGlass`. Pass `const SizedBox.shrink()` for an empty container
- Breaking: `height` and `width` are no longer fields on `GlassContainer`. They are still constructor arguments and are merged into `constraints`
- Add `GlassContainerLegacy`, the 4.x implementation, as a fallback in case the shader causes issues on a device. It is deprecated and will be removed in a future version
- glass_kit now only imports `package:flutter/widgets.dart` instead of `package:flutter/material.dart`, which is deprecated in newer Flutter versions
- Add more samples to the example app and update it to `font_awesome_flutter` 11
- Increase test coverage to 99%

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
