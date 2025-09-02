import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Hotel list page displays correctly', (WidgetTester tester) async {
    // สร้างแอป
    await tester.pumpWidget(MyApp()); // แก้จาก HotelApp เป็น MyApp

    // ตรวจว่ามีชื่อโรงแรมบนหน้าจอ
    expect(find.text('โรงแรมเอราวัณ'), findsOneWidget);
    expect(find.text('โรงแรมเชียงใหม่วิว'), findsOneWidget);
    expect(find.text('โรงแรมพัทยารีสอร์ท'), findsOneWidget);
  });

  testWidgets('Navigate to hotel detail page', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // กดไปที่ "โรงแรมเชียงใหม่วิว"
    await tester.tap(find.text('โรงแรมเชียงใหม่วิว'));
    await tester.pumpAndSettle();

    // ตรวจว่าหน้ารายละเอียดถูกเปิด และแสดงข้อมูลที่ถูกต้อง
    expect(find.text('โรงแรมเชียงใหม่วิว'), findsOneWidget);
    expect(find.text('1800 บาท/คืน'), findsOneWidget);
    expect(find.textContaining('ภูเขา'), findsOneWidget); // ตรงกับ description ที่เราใส่
  });
}
