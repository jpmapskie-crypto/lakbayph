// Basic smoke test for LakbayPH.
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:lakbayph/core/providers/app_state.dart';
import 'package:lakbayph/main.dart';

void main() {
  testWidgets('LakbayApp boots without error', (tester) async {
    final state = AppState();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: state,
        child: const LakbayApp(),
      ),
    );
    await tester.pump();
    // App should render at least one MaterialApp.
    expect(find.byType(LakbayApp), findsOneWidget);
  });
}
