import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exercise_week4/main.dart';

void main() {
  testWidgets('App loads home menu', (WidgetTester tester) async {
    await tester.pumpWidget(ExerciseApp());

    // Kiểm tra tiêu đề app
    expect(find.text('Exercise Week 4'), findsOneWidget);

    // Kiểm tra menu có hiển thị
    expect(find.text('1. ListView Exercise'), findsOneWidget);
  });
}