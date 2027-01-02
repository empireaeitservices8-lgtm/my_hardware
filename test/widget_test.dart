import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_hardware/widgets/zemyora_logo_widget.dart';

void main() {
  testWidgets('ZemyoraBrandLockupWidget renders brand text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ZemyoraBrandLockupWidget(),
        ),
      ),
    );

    expect(find.text('ZEMYORA'), findsOneWidget);
    expect(find.text('AYURVEDA WELLNESS RETREAT'), findsOneWidget);
  });
}
