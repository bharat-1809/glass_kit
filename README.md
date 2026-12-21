<div align="center">

![Glass Kit](https://raw.githubusercontent.com/bharat-1809/glass_kit/main/display/glass_kit_banner.png)
<br>

A package containing widgets to implement glass morphism in flutter apps

</div><br>

<div align="center">

[![Platform](https://img.shields.io/badge/Platform-Flutter-02569B?logo=flutter)](https://flutter.dev)
[![Pub Package](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/bharat-1809/c15d01ed27d5660325918fcb7fa57a2c/raw)](https://pub.dev/packages/glass_kit)
[![CI](https://github.com/bharat-1809/glass_kit/actions/workflows/main.yml/badge.svg)](https://github.com/bharat-1809/glass_kit/actions/workflows/main.yml)
[![Codecov Coverage](https://codecov.io/gh/bharat-1809/glass_kit/branch/main/graph/badge.svg?token=N0DFJC64ZA)](https://codecov.io/gh/bharat-1809/glass_kit)
[![License: MIT](https://img.shields.io/github/license/bharat-1809/glass_kit)](https://opensource.org/licenses/MIT)
[![Donate](https://img.shields.io/badge/Donate-PayPal-00457C?logo=paypal)](https://www.paypal.me/bsharma1809)

</div><br>

# Table of contents

- [About](#about)
- [What's new in 5.0.0](#whats-new-in-500)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Shader warm-up](#shader-warm-up)
- [Migrating to 5.0.0](#migrating-to-500)
- [Bugs or Requests](#bugs-or-requests)
- [Contributors](#contributors)
- [License](#license)

# About

GlassMorphism, is a new UI trend with a huge popularity among designers. Glass Kit provides you with widgets and other elements to implement this style in your flutter apps easily and efficiently.<br>

## Gallery:

<br><br>
<img src="https://raw.githubusercontent.com/bharat-1809/glass_kit/main/display/home_theme.png" width=250 alt="ios-themed-glassmorphism"/> &nbsp; &nbsp; &nbsp; &nbsp;
<img src="https://raw.githubusercontent.com/bharat-1809/glass_kit/main/display/card.png" width=250 alt="glassmorphism-in-card"/>
<br>

Source code for the above can be found in the example directory [here](https://github.com/bharat-1809/glass_kit/tree/main/example/lib)

<br>

# What's new in 5.0.0

`GlassContainer` is rebuilt for performance. Frosted glass is now drawn by a GPU shader instead of a noise image, and the widget no longer uses a `Stack` or `LayoutBuilder`.

| Frosted `GlassContainer` | 4.x | 5.0.0 |
|---|---|---|
| Elements / render objects | 26 / 20 | 14 / 9 |
| Build, layout and paint for 30 containers | 3.1 ms/frame | 1.6 ms/frame |
| Image memory for 7 container sizes | 854 KB | 0 KB |

It also lays out like a regular `Container` now, so it works with `Expanded`, `Flexible`, `FittedBox` and `constraints`. A few things changed in how you use it, see [Migrating to 5.0.0](#migrating-to-500).

# Getting Started

You should add the following to the `pubspec.yaml` file:

```yaml
dependencies:
  glass_kit: ^5.0.0
```

You should then run `flutter packages get` in your terminal so as to get the package.<br>

Now import the package in the dart file:

```dart
import 'package:glass_kit/glass_kit.dart';
```

# Usage

To create a basic clear glass container you can use the `clearGlass` constructor. If needed, just provide the `height` and `width` and you are good to go. The `clearGlass` and `frostedGlass` constructors assign default values to the properties if not provided.

```dart
GlassContainer.clearGlass(child: Child());
```

To create a frosted glass container use the `frostedGlass` constructor.

```dart
GlassContainer.frostedGlass(width: 300, child: Child());
```

Depending on your requirements you can tweak with the properties and create awesome glass widgets. You can also use the `GlassContainer` constructor to create fully customizable glass widgets.<br><br>
**__Note :__** GlassContainer comes with properties as in a regular Container but with some exceptions and additions. Checkout the [*docs*](https://pub.dev/documentation/glass_kit/latest/glass_kit/GlassContainer-class.html#instance-properties) for the list of properties and their default values.
<br><br>

Here's a fully customized GlassContainer with shape as circle:

```dart
GlassContainer(
  height: 300,
  shape: BoxShape.circle,
  gradient: LinearGradient(
    colors: [Colors.white.withValues(alpha: 0.40), Colors.white.withValues(alpha: 0.10)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  borderGradient: LinearGradient(
    colors: [
      Colors.white.withValues(alpha: 0.60),
      Colors.white.withValues(alpha: 0.10),
      Colors.lightBlueAccent.withValues(alpha: 0.05),
      Colors.lightBlueAccent.withValues(alpha: 0.6),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.39, 0.40, 1.0],
  ),
  blur: 15.0,
  borderWidth: 1.5,
  isFrostedGlass: true,
  frostedOpacity: 0.12,
  boxShadow: [
    BoxShadow(color: Colors.black.withValues(alpha: 0.20), blurRadius: 12),
  ],
  alignment: Alignment.center,
  margin: EdgeInsets.all(8.0),
  padding: EdgeInsets.all(8.0),
  child: Text('Glass'),
);
```
**__Note :__** You can also provide `borderRadius` but when the shape is `BoxShape.rectangle`.<br>

# Shader warm-up

Frosted glass uses a fragment shader for the noise effect. To avoid a short fade-in on first render, preload it with `GlassContainer.warmUp()`. The simplest place is before `runApp`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GlassContainer.warmUp();
  runApp(MyApp());
}
```

You don't have to block startup on it. Call it any time before the first frosted `GlassContainer` is shown, for example in a splash screen or in `initState` of the screen before it. The shader loads once and is reused by every container after that.

# Migrating to 5.0.0

Most apps only need to check these:

- `child` is now required. Pass `const SizedBox.shrink()` if you need an empty container.
- `height` and `width` are still optional constructor arguments, same as `Container`. Only the `height` and `width` getters on the widget are gone, they are merged into `constraints`.
- `GlassContainer` now sizes and paints like `Container`. When the parent forces a size (for example the width of a vertical `ListView`), the glass fills it. Wrap it in `Center` or `Align` to keep a fixed-size card.
- If you run into problems with the shader-based frosted effect, `GlassContainerLegacy` keeps the old image-based implementation. It is deprecated and will be removed in a future version, so please [open an issue](https://github.com/bharat-1809/glass_kit/issues/new?template=bug_report.md) if you need it.

# Bugs or Requests

If you encounter any problems feel free to open an [issue](https://github.com/bharat-1809/glass_kit/issues/new?assignees=&labels=bug&template=bug_report.md&title=). If you feel the library is missing a feature, please raise a [ticket](https://github.com/bharat-1809/glass_kit/issues/new?assignees=&labels=&template=feature_request.md&title=) on GitHub and I'll look into it. Pull requests are also welcome.

See [Contributing.md](https://github.com/bharat-1809/glass_kit/blob/main/CONTRIBUTING.md).

# Contributors

<!-- TODO: Uncomment this when a contributor is available to add -->
Thanks goes to these wonderful people ([emoji key](https://allcontributors.org/docs/en/emoji-key)):

<!-- ALL-CONTRIBUTORS-LIST:START - Do not remove or modify this section -->
<!-- prettier-ignore-start -->
<!-- markdownlint-disable -->
<table>
  <tbody>
    <tr>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/KABILAN235"><img src="https://avatars.githubusercontent.com/u/51330370?v=4?s=100" width="100px;" alt="Kabilan VS"/><br /><sub><b>Kabilan VS</b></sub></a><br /><a href="https://github.com/bharat-1809/glass_kit/issues?q=author%3AKABILAN235" title="Bug reports">🐛</a> <a href="https://github.com/bharat-1809/glass_kit/commits?author=KABILAN235" title="Code">💻</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/maeddin"><img src="https://avatars.githubusercontent.com/u/43761463?v=4?s=100" width="100px;" alt="Martin Klüpfel"/><br /><sub><b>Martin Klüpfel</b></sub></a><br /><a href="#maintenance-maeddin" title="Maintenance">🚧</a> <a href="https://github.com/bharat-1809/glass_kit/commits?author=maeddin" title="Code">💻</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://mtbo.org"><img src="https://avatars.githubusercontent.com/u/8981380?v=4?s=100" width="100px;" alt="Vladimir E. Koltunov"/><br /><sub><b>Vladimir E. Koltunov</b></sub></a><br /><a href="https://github.com/bharat-1809/glass_kit/issues?q=author%3APROGrand" title="Bug reports">🐛</a> <a href="https://github.com/bharat-1809/glass_kit/commits?author=PROGrand" title="Code">💻</a></td>
    </tr>
  </tbody>
</table>

<!-- markdownlint-restore -->
<!-- prettier-ignore-end -->

<!-- ALL-CONTRIBUTORS-LIST:END -->

This project follows the [all-contributors](https://github.com/all-contributors/all-contributors) specification. Contributions of any kind are welcome! See [Contributing.md](https://github.com/bharat-1809/glass_kit/blob/main/CONTRIBUTING.md).

# License

**glass_kit** is licensed under `MIT License`
