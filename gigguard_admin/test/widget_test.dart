import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gigguard_admin/main.dart';

void main() {
  testWidgets('Admin app boots', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: GigGuardAdminApp()));
    expect(find.textContaining('GigGuard'), findsOneWidget);
  });
}
