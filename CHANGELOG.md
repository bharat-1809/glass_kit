## 5.0.0

- Rebuild `GlassContainer` for performance. Frosted glass now uses a GPU shader instead of a noise image, and the widget no longer uses `Stack` or `LayoutBuilder`
- About 2x faster build, layout and paint, and no image memory for frosted glass
- Add `GlassContainer.warmUp()` to preload the shader
- `GlassContainer` now lays out like `Container`. Add `constraints` parameter
- Breaking: `GlassContainer` fills the space its parent gives it, like `Container`. Wrap it in `Center` or `Align` to keep the 4.x size
- Breaking: `child` is now required
- Breaking: remove `height` and `width` getters. They are still optional constructor arguments
- Add deprecated `GlassContainerLegacy` with the 4.x implementation as a fallback
- Use `package:flutter/widgets.dart` instead of the deprecated `package:flutter/material.dart`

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
