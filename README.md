# رحلة داخل جسم الإنسان — تطبيق Flutter تعليمي عن الجهاز الهضمي

## التشغيل (مرة واحدة)

هذا المشروع يحتوي على كود Dart (`lib/`) والموارد فقط، ولا يحتوي على مجلدي `android/` و`ios/`. لتوليدهما:

```bash
cd digestive_journey
flutter create . --project-name digestive_journey --org com.example --platforms android,ios
flutter pub get
dart run flutter_launcher_icons     # يولّد أيقونة التطبيق من assets/icon/app_icon.png
flutter run
```

الحد الأدنى: Flutter 3.27 (Dart 3.6) لأن الكود يستخدم `Color.withValues` و`TabBarThemeData`.

### الصوت العربي (flutter_tts)
- أندرويد: أضف داخل `android/app/src/main/AndroidManifest.xml` (خارج `<application>`):
  ```xml
  <queries>
    <intent><action android:name="android.intent.action.TTS_SERVICE"/></intent>
  </queries>
  ```
  وتأكد من تثبيت صوت عربي في إعدادات «تحويل النص إلى كلام» بالجهاز (مثل Google TTS).
- iOS: يعمل مع أصوات النظام العربية.

## هيكل المشروع

| المسار | المحتوى |
|---|---|
| `lib/main.dart` | نقطة البداية، RTL، اللغة العربية |
| `lib/theme.dart` | الألوان والثيم |
| `lib/data/organs.dart` | بيانات الأعضاء التسعة (الموقع، الوظيفة، الدور، معلومة) |
| `lib/data/questions.dart` | أسئلة الاختبار (اختيار متعدد، صح/خطأ، توصيل) |
| `lib/widgets/digestive_painter.dart` | الرسم التشريحي، اختبار اللمس، مسار الطعام المتحرك |
| `lib/widgets/digestive_diagram.dart` | الرسم التفاعلي والعرض المقرّب للعضو |
| `lib/widgets/organ_image.dart` | صورة العضو (صورة حقيقية إن وُجدت، وإلا رسم مقرّب) |
| `lib/widgets/match_game.dart` | لعبة التوصيل (تُستخدم في النشاط وفي الاختبار) |
| `lib/screens/` | الرئيسية، الرحلة، الأعضاء (استكشاف/ترتيب/توصيل)، الاختبار، المعلومات |

## الصور الواقعية للأعضاء
الرسوم التشريحية مرسومة بالكود. للحصول على صور واقعية ضع ملفات JPG في `assets/images/` بالأسماء الموضحة في `assets/images/README.txt` (مثل `stomach.jpg`)، وسيعرضها التطبيق تلقائيًا بدل الرسم المقرّب. تأكد من ترخيص الصور (مثل Wikimedia Commons) واذكر المصدر.
