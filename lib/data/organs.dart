import 'package:flutter/material.dart';

class Organ {
  final String id;
  final String name;
  final String location;
  final String function;
  final String role;
  final String fact;
  final String matchText;
  final Color color;
  final IconData icon;
  final bool main;
  final Offset zoomAt;
  final double zoom;

  const Organ({
    required this.id,
    required this.name,
    required this.location,
    required this.function,
    required this.role,
    required this.fact,
    required this.matchText,
    required this.color,
    required this.icon,
    required this.zoomAt,
    required this.zoom,
    this.main = true,
  });

  String get speech =>
      '$name. الموقع: $location الوظيفة: $function الدور في الهضم: $role معلومة: $fact';
}

const List<Organ> organs = [
  Organ(
    id: 'mouth',
    name: 'الفم',
    location: 'في مقدمة الوجه، وهو بداية القناة الهضمية.',
    function: 'يستقبل الطعام ويقطّعه ويطحنه ويبلّله باللعاب ليسهل بلعه.',
    role:
        'تقطّع القواطع والأنياب الطعام وتطحنه الأضراس، ويقلّبه اللسان ويدفعه نحو البلع، ويحتوي اللعاب على إنزيم الأميليز الذي يبدأ هضم النشا.',
    fact: 'يفرز الفم ما بين نصف لتر ولتر ونصف من اللعاب يوميًا تقريبًا.',
    matchText: 'مضغ الطعام وبدء هضم النشا باللعاب',
    color: Color(0xFFE56B73),
    icon: Icons.restaurant_rounded,
    zoomAt: Offset(50, 19),
    zoom: 3.4,
  ),
  Organ(
    id: 'esophagus',
    name: 'البلعوم والمريء',
    location:
        'يبدأ البلعوم خلف الفم والأنف، ويمتد المريء في الرقبة والصدر خلف القصبة الهوائية حتى المعدة.',
    function: 'نقل الطعام من الفم إلى المعدة.',
    role:
        'عند البلع يُغلق لسان المزمار القصبة الهوائية، فتدخل اللقمة المريء، وتدفعها عضلاته بحركة دودية (تقلصات متتابعة) حتى تصل إلى المعدة خلال ثوانٍ.',
    fact: 'طول المريء نحو 25 سنتيمترًا، ويدفع الطعام حتى لو كنت مستلقيًا.',
    matchText: 'نقل الطعام إلى المعدة بالحركة الدودية',
    color: Color(0xFFD77A7A),
    icon: Icons.arrow_downward_rounded,
    zoomAt: Offset(51, 38),
    zoom: 2.6,
  ),
  Organ(
    id: 'stomach',
    name: 'المعدة',
    location: 'في الجزء العلوي الأيسر من البطن، تحت الحجاب الحاجز.',
    function: 'تخزين الطعام مؤقتًا وخلطه بالعصارة المعدية.',
    role:
        'تعصر عضلاتها الطعام وتخلطه بحمض الهيدروكلوريك والبيبسين لبدء هضم البروتينات، فيتحول إلى سائل غليظ يسمى الكيموس. ويحمي المخاط جدارها من الحمض.',
    fact: 'يمكث الطعام في المعدة غالبًا من ساعتين إلى أربع ساعات حسب نوعه.',
    matchText: 'خلط الطعام بالعصارة المعدية وهضم البروتينات',
    color: Color(0xFFE58A8A),
    icon: Icons.bubble_chart_rounded,
    zoomAt: Offset(60, 63),
    zoom: 3.0,
  ),
  Organ(
    id: 'small',
    name: 'الأمعاء الدقيقة',
    location: 'في وسط البطن وأسفله، ملتفة داخل إطار الأمعاء الغليظة.',
    function: 'إكمال الهضم وامتصاص معظم العناصر الغذائية إلى الدم.',
    role:
        'تصب فيها عصارة البنكرياس والصفراء، وتغطي جدرانها زغابات دقيقة تزيد مساحة الامتصاص. وتتكون من الاثني عشر والصائم واللفائفي.',
    fact: 'يبلغ طولها نحو ستة أمتار تقريبًا، وتسمى «دقيقة» لأن قطرها أصغر.',
    matchText: 'إكمال الهضم وامتصاص معظم العناصر الغذائية',
    color: Color(0xFFEE9A8D),
    icon: Icons.waves_rounded,
    zoomAt: Offset(50, 108),
    zoom: 2.6,
  ),
  Organ(
    id: 'large',
    name: 'الأمعاء الغليظة',
    location:
        'تحيط بالأمعاء الدقيقة على شكل إطار: صاعدة على الجهة اليمنى، ثم مستعرضة، ثم نازلة على الجهة اليسرى.',
    function: 'امتصاص الماء والأملاح وتكوين الفضلات.',
    role:
        'تمتص الماء من بقايا الطعام غير المهضومة، وتعيش فيها بكتيريا نافعة، فتتحول البقايا إلى فضلات شبه صلبة.',
    fact: 'طولها نحو متر ونصف، وهي أقصر من الدقيقة لكنها أعرض منها.',
    matchText: 'امتصاص الماء وتكوين الفضلات',
    color: Color(0xFFC9695C),
    icon: Icons.water_drop_rounded,
    zoomAt: Offset(50, 108),
    zoom: 2.3,
  ),
  Organ(
    id: 'rectum',
    name: 'المستقيم وفتحة الشرج',
    location: 'في نهاية القناة الهضمية أسفل الحوض، وتنتهي بفتحة الشرج.',
    function: 'تخزين الفضلات مؤقتًا ثم طردها من الجسم.',
    role:
        'يمتلئ المستقيم بالفضلات فيشعر الإنسان بالحاجة إلى الإخراج، وتتحكم عضلات عاصرة في فتحة الشرج فتنفتح وقت الإخراج وتبقى مغلقة بقية الوقت.',
    fact: 'قد تستغرق رحلة الطعام كاملة من يوم إلى ثلاثة أيام تقريبًا.',
    matchText: 'تخزين الفضلات ثم طردها عبر فتحة الشرج',
    color: Color(0xFFB85A50),
    icon: Icons.exit_to_app_rounded,
    zoomAt: Offset(50, 130),
    zoom: 3.4,
  ),
  Organ(
    id: 'liver',
    name: 'الكبد',
    location: 'في أعلى يمين البطن، تحت الحجاب الحاجز.',
    function: 'إنتاج الصفراء ومعالجة العناصر الغذائية القادمة من الأمعاء.',
    role:
        'تفتّت الصفراء التي ينتجها الكبد الدهون إلى قطرات صغيرة فيسهل هضمها. والكبد عضو مساعد: لا يمر الطعام عبره.',
    fact: 'الكبد أكبر عضو داخلي في الجسم، ويزن نحو كيلوغرام ونصف.',
    matchText: 'إنتاج الصفراء التي تساعد على هضم الدهون',
    color: Color(0xFF8E3B2E),
    icon: Icons.science_rounded,
    main: false,
    zoomAt: Offset(32, 59),
    zoom: 3.4,
  ),
  Organ(
    id: 'pancreas',
    name: 'البنكرياس',
    location: 'خلف المعدة، ويمتد أفقيًا قرب بداية الأمعاء الدقيقة.',
    function: 'إفراز عصارة بنكرياسية غنية بالإنزيمات الهاضمة.',
    role:
        'تهضم إنزيماتها الكربوهيدرات والبروتينات والدهون، وتُصب العصارة في الاثني عشر. كما ينتج البنكرياس هرمون الإنسولين الذي ينظم سكر الدم.',
    fact: 'للبنكرياس عملان مهمان: المساعدة على الهضم، وتنظيم سكر الدم.',
    matchText: 'إفراز إنزيمات هاضمة إلى الأمعاء الدقيقة',
    color: Color(0xFFE3B86A),
    icon: Icons.biotech_rounded,
    main: false,
    zoomAt: Offset(58, 85),
    zoom: 3.4,
  ),
  Organ(
    id: 'gallbladder',
    name: 'المرارة',
    location: 'كيس صغير أخضر اللون تحت الكبد مباشرة.',
    function: 'تخزين الصفراء وتركيزها.',
    role:
        'عند وصول وجبة دسمة إلى الأمعاء تنقبض المرارة وتدفع الصفراء إلى الاثني عشر لتساعد على هضم الدهون.',
    fact: 'المرارة لا تصنع الصفراء بل تخزنها، ويمكن للإنسان أن يعيش دونها.',
    matchText: 'تخزين الصفراء وتركيزها',
    color: Color(0xFF5E9B45),
    icon: Icons.opacity_rounded,
    main: false,
    zoomAt: Offset(41, 67),
    zoom: 3.6,
  ),
];

/// ترتيب مرور الطعام عبر الأعضاء الرئيسية.
const List<String> mainOrder = [
  'mouth',
  'esophagus',
  'stomach',
  'small',
  'large',
  'rectum',
];

Organ organById(String id) => organs.firstWhere((o) => o.id == id);
