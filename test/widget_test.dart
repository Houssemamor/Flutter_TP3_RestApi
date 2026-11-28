import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_tp3_api/main.dart';
import 'package:flutter_tp3_api/SeriesProvider.dart';

void main() {
  // Network is not touched here: only the provider-bound shell is rendered.
  testWidgets('series shell renders with provider', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(create: (_) => SeriesProvider(), child: MyApp()),
    );
    await tester.pump();
    expect(find.byType(Scaffold), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
