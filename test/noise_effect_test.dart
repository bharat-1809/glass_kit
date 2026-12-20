import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:glass_kit/src/noise_effect.dart';
import 'package:material_ui/material_ui.dart';

List<String> _describe(Diagnosticable object) {
  return object
      .toDiagnosticsNode()
      .getProperties()
      .where((p) => !p.isFiltered(DiagnosticLevel.info))
      .map((p) => p.toString())
      .toList();
}

void main() {
  testWidgets('NoiseShaderWidget paints with the given settings',
      (WidgetTester tester) async {
    expect(await tester.runAsync(GlassContainer.warmUp), isTrue);
    await tester.pumpWidget(const NoiseShaderWidget(
      opacity: 0.3,
      scale: 2,
      blendMode: BlendMode.overlay,
      child: SizedBox(width: 50, height: 50),
    ));

    final painter = tester
        .widget<CustomPaint>(find.byKey(const ValueKey('gk_noise')))
        .painter! as NoisePainter;
    expect(painter.opacity, 0.3);
    expect(painter.scale, 2);
    expect(painter.blendMode, BlendMode.overlay);

    // shouldRepaint only when a setting changes.
    NoisePainter copy({double? scale, double? opacity, BlendMode? blendMode}) =>
        NoisePainter(
          painter.shader,
          scale: scale ?? painter.scale,
          opacity: opacity ?? painter.opacity,
          blendMode: blendMode ?? painter.blendMode,
        );
    expect(painter.shouldRepaint(copy()), isFalse);
    expect(painter.shouldRepaint(copy(scale: 1)), isTrue);
    expect(painter.shouldRepaint(copy(opacity: 0.1)), isTrue);
    expect(
        painter.shouldRepaint(copy(blendMode: BlendMode.difference)), isTrue);

    expect(_describe(painter),
        containsAll(['scale: 2.0', 'opacity: 0.3', 'blendMode: overlay']));
    expect(
        _describe(
            copy(scale: 1, opacity: 0.1, blendMode: BlendMode.difference)),
        isEmpty,
        reason: 'default values are hidden');
  });

  test('NoiseShaderWidget diagnostics list non-default settings', () {
    const custom = NoiseShaderWidget(
      opacity: 0.3,
      scale: 2,
      blendMode: BlendMode.overlay,
      child: SizedBox(),
    );
    expect(_describe(custom),
        containsAll(['opacity: 0.3', 'scale: 2.0', 'blendMode: overlay']));
    expect(_describe(const NoiseShaderWidget(child: SizedBox())), isEmpty);
  });
}
