import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindloop/main.dart';

void main() {
  testWidgets('MindLoop app renders today training desk', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MindLoopApp()));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('今日训练台'), findsWidgets);
  });
}
