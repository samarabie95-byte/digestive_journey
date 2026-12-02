import 'package:flutter_test/flutter_test.dart';
import 'package:digestive_journey/main.dart';
import 'package:digestive_journey/widgets/digestive_painter.dart';
import 'package:flutter/painting.dart';

void main() {
  testWidgets('الصفحة الرئيسية تعرض الأزرار الأربعة', (tester) async {
    await tester.pumpWidget(const DigestiveApp());
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('رحلة داخل جسم الإنسان'), findsOneWidget);
    expect(find.text('ابدأ الرحلة التعليمية'), findsOneWidget);
    expect(find.text('تعرف على أعضاء الجهاز الهضمي'), findsOneWidget);
    expect(find.text('اختبر معلوماتك'), findsOneWidget);
    expect(find.text('معلومات إضافية'), findsOneWidget);
  });

  test('اختبار اللمس يعيد العضو الصحيح', () {
    expect(G.hit(const Offset(62, 62)), 'stomach');
    expect(G.hit(const Offset(28, 58)), 'liver');
    expect(G.hit(const Offset(50, 19.5)), 'mouth');
    expect(G.hit(const Offset(26, 105)), 'large');
    expect(G.hit(const Offset(50, 132)), 'rectum');
    expect(G.hit(const Offset(2, 2)), isNull);
  });

  test('مسار الطعام يبدأ من الفم وينتهي في المستقيم', () {
    expect(G.organAt(0), 'mouth');
    expect(G.organAt(1), 'rectum');
    expect(G.tMid('stomach')!, greaterThan(G.tMid('esophagus')!));
    expect(G.tMid('liver'), isNull);
  });
}
