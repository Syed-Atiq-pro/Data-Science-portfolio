import 'package:flutter_test/flutter_test.dart'; import 'package:nano_habits/app/app.dart';
void main() { testWidgets('home presents a create habit action', (tester) async { await tester.pumpWidget(const NanoApp()); expect(find.text('Create a habit'), findsOneWidget); }); }
