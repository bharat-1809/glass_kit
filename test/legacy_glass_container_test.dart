// GlassContainerLegacy is deprecated but still public, so it stays tested
// until it is removed.
// ignore_for_file: deprecated_member_use_from_same_package

import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    );

Finder get _legacy => find.byType(GlassContainerLegacy);

void main() {
  group('GlassContainerLegacy layout:', () {
    testWidgets('uses width and height', (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 120,
        height: 80,
        color: Colors.white,
        borderColor: Colors.black,
      )));

      expect(tester.getSize(_legacy), const Size(120, 80));
    });

    testWidgets('circle uses height as diameter', (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 300,
        height: 90,
        shape: BoxShape.circle,
        color: Colors.white,
        borderColor: Colors.black,
      )));

      expect(tester.getSize(_legacy), const Size(90, 90));
      expect(find.byType(ClipOval), findsOneWidget);
      expect(find.byType(ClipRRect), findsNothing);
    });

    testWidgets('rectangle is clipped with ClipRRect and default radius',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 100,
        height: 100,
        color: Colors.white,
        borderColor: Colors.black,
      )));

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, kBorderRadius);
    });

    testWidgets('applies margin, padding, alignment and transform',
        (WidgetTester tester) async {
      final transform = Matrix4.rotationZ(0.1);
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 100,
        height: 100,
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(5),
        alignment: Alignment.bottomRight,
        transform: transform,
        transformAlignment: Alignment.center,
        color: Colors.white,
        borderColor: Colors.black,
        child: const SizedBox(key: Key('child')),
      )));

      // Margin is added outside the 100x100 box.
      expect(tester.getSize(_legacy), const Size(120, 120));

      final outer = tester.widget<Container>(
          find.descendant(of: _legacy, matching: find.byType(Container)).first);
      expect(outer.margin, const EdgeInsets.all(10));
      expect(outer.transform, transform);
      expect(outer.transformAlignment, Alignment.center);

      final inner = tester.widgetList<Container>(find.byType(Container)).where(
          (c) =>
              c.padding == const EdgeInsets.all(5) &&
              c.alignment == Alignment.bottomRight);
      expect(inner, hasLength(1));
      expect(find.byKey(const Key('child')), findsOneWidget);
    });

    testWidgets('paints boxShadow on the outer container',
        (WidgetTester tester) async {
      const shadow = BoxShadow(color: Colors.black, blurRadius: 4);
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 100,
        height: 100,
        boxShadow: const [shadow],
        color: Colors.white,
        borderColor: Colors.black,
      )));

      final outer = tester.widget<Container>(
          find.descendant(of: _legacy, matching: find.byType(Container)).first);
      expect((outer.decoration! as BoxDecoration).boxShadow, const [shadow]);
    });

    testWidgets('fills a bounded parent when no size is given',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(SizedBox(
        width: 150,
        height: 60,
        child: GlassContainerLegacy(
          color: Colors.white,
          borderColor: Colors.black,
        ),
      )));

      expect(tester.getSize(_legacy), const Size(150, 60));
    });
  });

  group('GlassContainerLegacy borders:', () {
    testWidgets('color border uses a Border and no painter',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 100,
        height: 100,
        color: Colors.white,
        borderColor: Colors.black,
        borderWidth: 3,
      )));

      expect(find.byType(CustomPaint), findsNothing);
      final decorated = tester
          .widgetList<Container>(find.byType(Container))
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .where((d) => d.border != null);
      expect(
          decorated.single.border, Border.all(color: Colors.black, width: 3));
    });

    testWidgets('gradient border on a rectangle uses RectBorderPainter',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        width: 100,
        height: 100,
        color: Colors.white,
        borderGradient: kBorderGradientFill,
      )));

      final paint = tester.widget<CustomPaint>(find.byType(CustomPaint));
      expect(paint.painter, isA<RectBorderPainter>());
    });

    testWidgets('gradient border on a circle uses CircleBorderPainter',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy(
        height: 100,
        shape: BoxShape.circle,
        gradient: kGradientFill,
        borderGradient: kBorderGradientFill,
      )));

      final paint = tester.widget<CustomPaint>(find.byType(CustomPaint));
      expect(paint.painter, isA<CircleBorderPainter>());
    });
  });

  group('GlassContainerLegacy frosted layer:', () {
    testWidgets('frostedGlass paints the noise image',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy.frostedGlass(
        width: 200,
        height: 100,
        frostedOpacity: 0.2,
      )));

      final image = tester.widget<Image>(find.byType(Image));
      final resize = image.image as ResizeImage;
      final asset = resize.imageProvider as AssetImage;
      expect(asset.keyName, 'packages/glass_kit/$kNoiseImage');
      expect(resize.width, 200);
      expect(resize.height, 100);

      final opacity = tester.widget<Opacity>(find.ancestor(
          of: find.byType(Image), matching: find.byType(Opacity)));
      expect(opacity.opacity, 0.2);

      // Let the asset load and decode, and make sure it did not fail.
      await tester.runAsync(
          () => precacheImage(image.image, tester.element(find.byType(Image))));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('frosted circle sizes the noise image as a square',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy.frostedGlass(
        width: 300,
        height: 80,
        shape: BoxShape.circle,
      )));

      final resize =
          tester.widget<Image>(find.byType(Image)).image as ResizeImage;
      expect(resize.width, 80);
      expect(resize.height, 80);
    });

    testWidgets('clearGlass has no noise image', (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy.clearGlass(
        width: 100,
        height: 100,
      )));

      expect(find.byType(Image), findsNothing);
      expect(find.byType(BackdropFilter), findsOneWidget);
    });

    testWidgets('frostedOpacity of 0 skips the noise image',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy.frostedGlass(
        width: 100,
        height: 100,
        frostedOpacity: 0,
      )));

      expect(find.byType(Image), findsNothing);
    });

    testWidgets('applies blur to the backdrop filter',
        (WidgetTester tester) async {
      await tester.pumpWidget(_wrap(GlassContainerLegacy.clearGlass(
        width: 100,
        height: 100,
        blur: 4,
      )));

      final filter = tester.widget<BackdropFilter>(find.byType(BackdropFilter));
      expect(filter.filter, ImageFilter.blur(sigmaX: 4, sigmaY: 4));
    });
  });

  group('GlassContainerLegacy constructors:', () {
    test('clearGlass and frostedGlass fill in defaults', () {
      final clear = GlassContainerLegacy.clearGlass();
      expect(clear.isFrostedGlass, isFalse);
      expect(clear.frostedOpacity, 0.0);
      expect(clear.blur, kBlur);
      expect(clear.borderWidth, kBorderWidth);
      expect(clear.gradient, kGradientFill);
      expect(clear.borderGradient, kBorderGradientFill);
      expect(clear.borderRadius, kBorderRadius);

      final frosted = GlassContainerLegacy.frostedGlass();
      expect(frosted.isFrostedGlass, isTrue);
      expect(frosted.frostedOpacity, kFrostedOpacity);
      expect(frosted.gradient, kGradientFill);
      expect(frosted.borderGradient, kBorderGradientFill);
    });

    test('colors replace the default gradients', () {
      final clear = GlassContainerLegacy.clearGlass(
        color: Colors.red,
        borderColor: Colors.blue,
      );
      expect(clear.gradient, isNull);
      expect(clear.borderGradient, isNull);

      final frosted = GlassContainerLegacy.frostedGlass(
        color: Colors.red,
        borderColor: Colors.blue,
      );
      expect(frosted.gradient, isNull);
      expect(frosted.borderGradient, isNull);
    });

    test('circle shapes have no borderRadius', () {
      expect(
        GlassContainerLegacy.clearGlass(shape: BoxShape.circle).borderRadius,
        isNull,
      );
      expect(
        GlassContainerLegacy.frostedGlass(shape: BoxShape.circle).borderRadius,
        isNull,
      );
      expect(
        GlassContainerLegacy(
          shape: BoxShape.circle,
          color: Colors.white,
          borderColor: Colors.black,
        ).borderRadius,
        isNull,
      );
    });

    test('asserts on invalid arguments', () {
      expect(() => GlassContainerLegacy(borderColor: Colors.black),
          throwsAssertionError);
      expect(() => GlassContainerLegacy(color: Colors.white),
          throwsAssertionError);
      expect(
        () => GlassContainerLegacy(
          color: Colors.white,
          borderColor: Colors.black,
          shape: BoxShape.circle,
          borderRadius: BorderRadius.circular(4),
        ),
        throwsAssertionError,
      );
    });

    test('getHeight and getWidth prefer explicit values', () {
      final sized = GlassContainerLegacy(
        width: 10,
        height: 20,
        color: Colors.white,
        borderColor: Colors.black,
      );
      const bounded = BoxConstraints(maxWidth: 100, maxHeight: 200);
      expect(sized.getWidth(bounded), 10);
      expect(sized.getHeight(bounded), 20);

      final unsized =
          GlassContainerLegacy(color: Colors.white, borderColor: Colors.black);
      expect(unsized.getWidth(bounded), 100);
      expect(unsized.getHeight(bounded), 200);
      expect(unsized.getWidth(const BoxConstraints()), isNull);
      expect(unsized.getHeight(const BoxConstraints()), isNull);
      expect(unsized.getWidth(), isNull);
      expect(unsized.getHeight(), isNull);
    });
  });

  group('GlassContainerLegacy diagnostics:', () {
    List<String> describe(GlassContainerLegacy widget) {
      final builder = DiagnosticPropertiesBuilder();
      widget.debugFillProperties(builder);
      return builder.properties
          .where((p) => !p.isFiltered(DiagnosticLevel.info))
          .map((p) => p.toString())
          .toList();
    }

    test('describes color backgrounds and borders', () {
      final description = describe(GlassContainerLegacy(
        width: 10,
        height: 10,
        color: const Color(0xFFFF0000),
        borderColor: const Color(0xFF0000FF),
        isFrostedGlass: true,
        transform: Matrix4.identity(),
      ));

      expect(
          description,
          contains(
              'bg: Color(alpha: 1.0000, red: 1.0000, green: 0.0000, blue: 0.0000, colorSpace: ColorSpace.sRGB)'));
      expect(
          description,
          contains(
              'borderColor: Color(alpha: 1.0000, red: 0.0000, green: 0.0000, blue: 1.0000, colorSpace: ColorSpace.sRGB)'));
      expect(description, contains('isfrostedGlass: true'));
      expect(description, contains('has transform'));
    });

    test('describes gradient backgrounds and borders', () {
      final description = describe(GlassContainerLegacy(
        gradient: kGradientFill,
        borderGradient: kBorderGradientFill,
      ));

      expect(description, contains('bg: $kGradientFill'));
      expect(description, contains('borderGradient: $kBorderGradientFill'));
    });
  });
}
