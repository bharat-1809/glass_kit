import 'package:flutter_test/flutter_test.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:material_ui/material_ui.dart';

// Kept in its own file so the shader cache starts empty: this covers the case
// where GlassContainer.warmUp() was not called before the first build.
void main() {
  testWidgets('noise appears after the shader loads without warmUp',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: GlassContainer.frostedGlass(
          height: 200,
          width: 300,
          child: const SizedBox(),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('gk_noise')), findsNothing);

    // Let the real asset load finish, then let the widget rebuild.
    expect(await tester.runAsync(GlassContainer.warmUp), isTrue);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('gk_noise')), findsOneWidget);
  });
}
