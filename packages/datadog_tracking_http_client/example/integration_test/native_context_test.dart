import 'dart:io';

import 'package:flashcat_flutter_plugin/flashcat_flutter_plugin.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Run on a device in release mode to exercise AOT JNI calls and iOS stripping.
  testWidgets('tracing reads the native context across repeated lookups',
      (tester) async {
    final sdk = DatadogSdk.instance;
    await sdk.initialize(
      DatadogConfiguration(
        clientToken: 'context-test',
        env: 'test',
        site: FlashcatSite.cn,
        rumConfiguration: DatadogRumConfiguration(
          applicationId: '11111111-1111-4111-8111-111111111111',
          actionEventMapper: (event) => event,
        ),
      ),
      TrackingConsent.notGranted,
    );
    addTearDown(sdk.flushAndDeinitialize);
    sdk.setUserInfo(id: '用户');
    sdk.setAccountInfo(id: 'account');

    // The native SDK publishes the new context asynchronously.
    for (var i = 0; i < 100; i++) {
      final snapshot = sdk.platform.getContext();
      if (snapshot?.userId == '用户' && snapshot?.accountId == 'account') {
        break;
      }
      await tester.pump(const Duration(milliseconds: 50));
    }

    for (var i = 0; i < 1000; i++) {
      final snapshot = sdk.platform.getContext();
      expect(snapshot?.userId, '用户');
      expect(snapshot?.accountId, 'account');
    }
  }, skip: !Platform.isAndroid && !Platform.isIOS);
}
