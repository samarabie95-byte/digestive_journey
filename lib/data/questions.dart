enum QType { mcq, tf, match }

class Question {
  final QType type;
  final String text;
  final List<String> options;
  final int answer;
  final String explanation;
  final List<String> pairIds;

  const Question({
    required this.type,
    required this.text,
    this.options = const [],
    this.answer = 0,
    this.explanation = '',
    this.pairIds = const [],
  });

  /// نسخة بترتيب خيارات عشوائي (لأسئلة الاختيار من متعدد فقط).
  Question shuffled() {
    if (type != QType.mcq) return this;
    final correct = options[answer];
    final o = [...options]..shuffle();
    return Question(
      type: type,
      text: text,
      options: o,
      answer: o.indexOf(correct),
      explanation: explanation,
    );
  }
}

const List<Question> _all = [
  Question(
    type: QType.mcq,
    text: 'أين يبدأ هضم النشا (مثل الخبز والأرز)؟',
    options: ['الفم', 'المعدة', 'الأمعاء الدقيقة', 'الكبد'],
    answer: 0,
    explanation:
        'لأن لعاب الفم يحتوي على إنزيم الأميليز الذي يبدأ تحليل النشا إلى سكريات أبسط.',
  ),
  Question(
    type: QType.mcq,
    text: 'ما العضو الذي ينقل الطعام من البلعوم إلى المعدة؟',
    options: ['القصبة الهوائية', 'المريء', 'المستقيم', 'المرارة'],
    answer: 1,
    explanation:
        'لأن المريء أنبوب عضلي يدفع الطعام إلى المعدة بالحركة الدودية.',
  ),
  Question(
    type: QType.mcq,
    text: 'أي حمض تفرزه المعدة ويساعد على هضم البروتينات؟',
    options: [
      'حمض الهيدروكلوريك',
      'حمض الخليك',
      'حمض الستريك',
      'حمض اللبنيك'
    ],
    answer: 0,
    explanation:
        'لأن العصارة المعدية تحتوي على حمض الهيدروكلوريك وإنزيم البيبسين، وهما يبدآن هضم البروتينات.',
  ),
  Question(
    type: QType.mcq,
    text: 'أين يحدث معظم امتصاص العناصر الغذائية؟',
    options: ['المعدة', 'الأمعاء الدقيقة', 'المريء', 'الفم'],
    answer: 1,
    explanation:
        'لأن جدار الأمعاء الدقيقة مغطى بزغابات تمتص الغذاء المهضوم إلى الدم.',
  ),
  Question(
    type: QType.mcq,
    text: 'أي عضو ينتج الصفراء؟',
    options: ['البنكرياس', 'المرارة', 'الكبد', 'المعدة'],
    answer: 2,
    explanation: 'لأن الكبد هو الذي يصنع الصفراء، أما المرارة فتخزنها وتركّزها.',
  ),
  Question(
    type: QType.mcq,
    text: 'ما الوظيفة الرئيسية للأمعاء الغليظة؟',
    options: [
      'هضم البروتينات',
      'امتصاص الماء وتكوين الفضلات',
      'إنتاج الصفراء',
      'مضغ الطعام'
    ],
    answer: 1,
    explanation:
        'لأن الأمعاء الغليظة تمتص الماء والأملاح من بقايا الطعام فتتكون الفضلات.',
  ),
  Question(
    type: QType.mcq,
    text: 'ما اسم حركة العضلات المتتابعة التي تدفع الطعام داخل القناة الهضمية؟',
    options: ['الحركة الدودية', 'الحركة الدورانية', 'الشهيق', 'النبض'],
    answer: 0,
    explanation:
        'لأن انقباض العضلات وانبساطها تباعًا يدفع الطعام إلى الأمام، وتسمى الحركة الدودية.',
  ),
  Question(
    type: QType.tf,
    text: 'المرارة هي العضو الذي يصنع الصفراء.',
    options: ['صح', 'خطأ'],
    answer: 1,
    explanation: 'لأن الكبد هو الذي يصنع الصفراء، والمرارة تخزنها فقط.',
  ),
  Question(
    type: QType.tf,
    text:
        'يفرز البنكرياس عصارة فيها إنزيمات تهضم الكربوهيدرات والبروتينات والدهون.',
    options: ['صح', 'خطأ'],
    answer: 0,
    explanation:
        'لأن عصارة البنكرياس غنية بالإنزيمات، وتصب في الأمعاء الدقيقة لإكمال الهضم.',
  ),
  Question(
    type: QType.tf,
    text: 'يمر الطعام داخل الكبد والبنكرياس أثناء رحلته في الجسم.',
    options: ['صح', 'خطأ'],
    answer: 1,
    explanation:
        'لأن الكبد والبنكرياس والمرارة أعضاء مساعدة، ترسل عصاراتها إلى الأمعاء ولا يمر الطعام عبرها.',
  ),
  Question(
    type: QType.tf,
    text: 'الأمعاء الدقيقة أطول من الأمعاء الغليظة.',
    options: ['صح', 'خطأ'],
    answer: 0,
    explanation:
        'لأن طول الدقيقة نحو ستة أمتار تقريبًا، بينما طول الغليظة نحو متر ونصف.',
  ),
  Question(
    type: QType.match,
    text: 'وصّل كل عضو بوظيفته الصحيحة.',
    pairIds: ['mouth', 'stomach', 'large'],
  ),
  Question(
    type: QType.match,
    text: 'وصّل كل عضو مساعد بدوره في الهضم.',
    pairIds: ['liver', 'pancreas', 'gallbladder'],
  ),
];

List<Question> buildQuiz() {
  final list = _all.map((q) => q.shuffled()).toList()..shuffle();
  return list;
}
