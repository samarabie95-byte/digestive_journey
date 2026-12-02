import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  static const List<(IconData, String, String)> _facts = [
    (Icons.timer_rounded, 'رحلة الطعام', 'قد تستغرق رحلة الطعام كاملة من يوم إلى ثلاثة أيام تقريبًا.'),
    (Icons.straighten_rounded, 'أنبوب طويل', 'طول القناة الهضمية عند البالغ يبلغ عدة أمتار، وتشغل الأمعاء الدقيقة معظمها.'),
    (Icons.water_drop_rounded, 'اللعاب', 'يفرز الفم ما بين نصف لتر ولتر ونصف من اللعاب كل يوم تقريبًا.'),
    (Icons.science_rounded, 'حمض المعدة', 'حمض المعدة قوي، ويحمي المخاط جدارها منه فلا يتأذى.'),
    (Icons.grain_rounded, 'الزغابات', 'الزغابات في الأمعاء الدقيقة تضاعف مساحة الامتصاص كثيرًا.'),
    (Icons.bug_report_rounded, 'بكتيريا نافعة', 'تعيش في الأمعاء الغليظة بكتيريا نافعة تساعد جسمك.'),
  ];

  static const List<(String, String)> _tips = [
    ('امضغ طعامك جيدًا', 'المضغ الجيد يسهّل الهضم ويساعد على الشعور بالشبع.'),
    ('اشرب الماء بانتظام', 'الماء يساعد على ليونة الفضلات وعلى عمل الجهاز الهضمي.'),
    ('تناول الألياف', 'الخضروات والفواكه والحبوب الكاملة تساعد حركة الأمعاء.'),
    ('اغسل يديك قبل الأكل', 'بذلك تبعد الجراثيم التي قد تسبب اضطراب المعدة.'),
    ('تحرّك ومارس الرياضة', 'النشاط البدني يساعد الأمعاء على الحركة السليمة.'),
    ('لا تُفرط في الأكل', 'الوجبات المعتدلة أسهل على المعدة من الوجبات الكبيرة جدًا.'),
  ];

  static const List<(String, String)> _glossary = [
    ('الإنزيم', 'مادة يصنعها الجسم تسرّع تحليل الطعام إلى أجزاء أصغر.'),
    ('الحركة الدودية', 'انقباض العضلات وانبساطها تباعًا لدفع الطعام داخل القناة الهضمية.'),
    ('الكيموس', 'السائل الغليظ الذي يتكون في المعدة من الطعام والعصارة المعدية.'),
    ('الصفراء', 'سائل يصنعه الكبد ويساعد على هضم الدهون.'),
    ('الزغابات', 'نتوءات صغيرة جدًا على جدار الأمعاء الدقيقة تمتص الغذاء.'),
    ('الامتصاص', 'انتقال الغذاء المهضوم من الأمعاء إلى الدم.'),
  ];

  Widget _title(String t, IconData i, Color c) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 18, 4, 10),
        child: Row(
          children: [
            Icon(i, color: c),
            const SizedBox(width: 8),
            Text(t, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('معلومات إضافية')),
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                children: [
                  _title('هل تعلم؟', Icons.lightbulb_rounded, const Color(0xFFD9962B)),
                  for (final f in _facts)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SectionCard(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.mint,
                              child: Icon(f.$1, color: AppColors.teal),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(f.$2, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                                  const SizedBox(height: 2),
                                  Text(f.$3, style: const TextStyle(fontSize: 15.5, height: 1.6)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  _title('عادات صحية لجهازك الهضمي', Icons.favorite_rounded, AppColors.coral),
                  for (final t in _tips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SectionCard(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle_rounded, color: AppColors.good),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(t.$1, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                                  const SizedBox(height: 2),
                                  Text(t.$2, style: const TextStyle(fontSize: 15.5, height: 1.6)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  _title('قاموس صغير', Icons.menu_book_rounded, AppColors.teal),
                  SectionCard(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Column(
                      children: [
                        for (final g in _glossary)
                          ExpansionTile(
                            shape: const Border(),
                            collapsedShape: const Border(),
                            title: Text(g.$1, style: const TextStyle(fontWeight: FontWeight.w900)),
                            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                            expandedAlignment: Alignment.centerRight,
                            children: [
                              Text(g.$2, style: const TextStyle(fontSize: 15.5, height: 1.6)),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
