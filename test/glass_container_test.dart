import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:material_ui/material_ui.dart';

List<String> _describe(GlassContainer widget) {
  final builder = DiagnosticPropertiesBuilder();
  widget.debugFillProperties(builder);
  return builder.properties
      .where((p) => !p.isFiltered(DiagnosticLevel.info))
      .map((p) => p.toString())
      .toList();
}

void main() {
  group('width and height combine with constraints:', () {
    const constraints = BoxConstraints(minWidth: 50, maxWidth: 300);

    test('in the default constructor', () {
      final c = GlassContainer(
        width: 100,
        constraints: constraints,
        color: Colors.white,
        borderColor: Colors.black,
        child: const SizedBox(),
      );
      expect(c.constraints, constraints.tighten(width: 100));
    });

    test('in clearGlass', () {
      final c = GlassContainer.clearGlass(
        height: 80,
        constraints: constraints,
        child: const SizedBox(),
      );
      expect(c.constraints, constraints.tighten(height: 80));
    });

    test('in frostedGlass', () {
      final c = GlassContainer.frostedGlass(
        width: 120,
        height: 80,
        constraints: constraints,
        child: const SizedBox(),
      );
      expect(c.constraints, constraints.tighten(width: 120, height: 80));
    });

    test('width outside the constraints is clamped', () {
      final c = GlassContainer.clearGlass(
        width: 500,
        constraints: constraints,
        child: const SizedBox(),
      );
      expect(c.constraints, BoxConstraints.tightFor(width: 300));
    });
  });

  testWidgets('paints boxShadow behind the glass with the same shape',
      (WidgetTester tester) async {
    const shadow = BoxShadow(color: Colors.black, blurRadius: 6);
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: GlassContainer(
          width: 100,
          height: 100,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [shadow],
          color: Colors.white,
          borderColor: Colors.black,
          child: const SizedBox(),
        ),
      ),
    ));

    final shadows = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .map((d) => d.decoration)
        .whereType<BoxDecoration>()
        .where((d) => d.boxShadow != null);
    expect(shadows, hasLength(1));
    expect(shadows.single.boxShadow, const [shadow]);
    expect(shadows.single.borderRadius, BorderRadius.circular(12));
    expect(tester.getSize(find.byType(GlassContainer)), const Size(100, 100));
  });

  group('diagnostics:', () {
    test('describe gradient background and border', () {
      final description = _describe(GlassContainer(
        gradient: kGradientFill,
        borderGradient: kBorderGradientFill,
        child: const SizedBox(),
      ));
      expect(description, contains('bg: $kGradientFill'));
      expect(description, contains('borderGradient: $kBorderGradientFill'));
    });

    test('describe color background and border', () {
      final description = _describe(GlassContainer(
        color: const Color(0xFFFF0000),
        borderColor: const Color(0xFF0000FF),
        child: const SizedBox(),
      ));
      expect(description.any((d) => d.startsWith('bg: Color(')), isTrue);
      expect(
          description.any((d) => d.startsWith('borderColor: Color(')), isTrue);
    });
  });
}
