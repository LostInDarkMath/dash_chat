import 'package:flutter_test/flutter_test.dart';

import 'package:dash_chat/dash_chat.dart';
import 'package:example/main.dart';

void main() {
  testWidgets('example app renders the chat', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(DashChat), findsOneWidget);
    expect(find.text('Chat app'), findsOneWidget);
  });
}
