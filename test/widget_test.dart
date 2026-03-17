import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_client/main.dart'; // your ChatApp import

void main() {
  testWidgets('Chat widget loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ChatApp());

    // Check the Conversation text exists
    expect(find.text('Conversation'), findsOneWidget);
  });
}