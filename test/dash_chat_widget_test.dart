import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dash_chat/dash_chat.dart';

void main() {
  testWidgets('sending a message shows it and the reply', (WidgetTester tester) async {
    final user = ChatUser(name: 'Albert', uid: '1');
    final otherUser = ChatUser(name: 'Steven', uid: '2');
    final messages = <ChatMessage>[];

    Future<bool> onSend(ChatMessage message) async {
      messages
        ..add(message)
        ..add(ChatMessage(text: 'Hey :)', user: otherUser));
      return true;
    }

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DashChat(user: user, messages: messages, onSend: onSend),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Hello', findRichText: true), findsOneWidget);
    expect(find.text('Hey :)', findRichText: true), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('uses the app theme for own messages and the long-press sheet works', (WidgetTester tester) async {
    const secondary = Color(0xFF123456);
    final user = ChatUser(name: 'Albert', uid: '1');
    final messages = <ChatMessage>[ChatMessage(text: 'Mine', user: user)];

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(colorScheme: const ColorScheme.light(secondary: secondary)),
        home: Scaffold(
          body: DashChat(user: user, messages: messages, onSend: (_) async => true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bubbleColors = tester
        .widgetList<Container>(find.byType(Container))
        .map((c) => c.decoration)
        .whereType<BoxDecoration>()
        .map((d) => d.color);
    expect(bubbleColors, contains(secondary));

    // The default long-press action opens a bottom sheet via Scaffold.of.
    await tester.longPress(find.text('Mine', findRichText: true));
    await tester.pumpAndSettle();
    expect(find.text('Copy to clipboard'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
