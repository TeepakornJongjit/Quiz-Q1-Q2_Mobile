import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('AppBar shows the student ID', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.textContaining(studentId), findsOneWidget);
  });

  testWidgets('saving a book adds it to Home', (t) async {
    await t.pumpWidget(const ReadingLogApp());

    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    final title = List.filled(70, 'B').join();
    await t.enterText(find.byType(TextFormField).at(0), title);
    await t.enterText(find.byType(TextFormField).at(1), '120');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();

    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
    expect(find.text(title), findsOneWidget);
    expect(find.text('120'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('going back from Add does not add a book', (t) async {
    await t.pumpWidget(const ReadingLogApp());

    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    await t.tap(find.byIcon(Icons.arrow_back));
    await t.pumpAndSettle();

    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
  });

  testWidgets('marking a book finished updates its row and counter', (t) async {
    await t.pumpWidget(const ReadingLogApp());

    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    const title = 'The Reading Book';
    await t.enterText(find.byType(TextFormField).at(0), title);
    await t.enterText(find.byType(TextFormField).at(1), '120');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();

    await t.tap(find.text(title));
    await t.pumpAndSettle();
    expect(find.text('จำนวนหน้า: 120'), findsOneWidget);

    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();

    expect(find.text('อ่านจบ 1/1 เล่ม'), findsOneWidget);
    expect(
      t.widget<Text>(find.text(title)).style?.decoration,
      TextDecoration.lineThrough,
    );
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });
}
