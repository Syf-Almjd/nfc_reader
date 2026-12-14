import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nfc_reader/main.dart';

void main() {
  const nfcChannel = MethodChannel('plugins.flutter.io/nfc_manager');

  testWidgets('shows the check-in screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('NFC Reader'), findsOneWidget);
    expect(find.text('Check In'), findsOneWidget);
  });

  testWidgets('Check In reports when NFC is not available',
      (WidgetTester tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      nfcChannel,
      (call) async => call.method == 'Nfc#isAvailable' ? false : null,
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(nfcChannel, null));

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Check In'));
    // The toast is inserted after a short delay and then animates in.
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NFC not available'), findsOneWidget);

    // Let the toast auto-close so no timers are left pending.
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
  });
}
