import 'package:flutter/material.dart';
import '../data/organs.dart';
import '../services/speaker.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/digestive_painter.dart';
import '../widgets/organ_image.dart';
import 'quiz.dart';

class _Stage {
  final String organId;
  final String title;
  final String story;
  final String question;
  final List<String> options;
  final int answer;
  final String hint;
  const _Stage({
    required this.organId,
    required this.title,
    required this.story,
    required this.question,
    required this.options,
    required this.answer,
    required this.hint,
  });
}

const List<_Stage> _stages = [
  _Stage(
    organId: 'mouth',
    title: 'المحطة الأولى: الفم',
    story:
        'يدخل الطعام إلى فمك، فتقطّعه القواطع والأنياب وتطحنه الأضراس، ويقلّبه اللسان، ويبلّله اللعاب. '
        'يحتوي اللعاب على إنزيم الأميليز الذي يبدأ هضم النشا (مثل الخبز والأرز). '
        'وهكذا يتحول الطعام إلى لقمة طرية سهلة البلع.',
    question: 'ماذا يفعل اللعاب بالطعام؟',
    options: [
      'يبلّله ويبدأ هضم النشا',
      'يجمّده ويحفظه',
      'يمتص الماء منه'
    ],
    answer: 0,
    hint: 'تذكّر: في اللعاب إنزيم الأميليز.',
  ),
  _Stage(
    organId: 'esophagus',
    title: 'المحطة الثانية: البلعوم والمريء',
    story:
        'عندما تبتلع، يدفع اللسان اللقمة إلى البلعوم، ويُغلق لسان المزمار القصبة الهوائية فتتجه اللقمة إلى المريء. '
        'ثم تنقبض عضلات المريء وتنبسط تباعًا في حركة دودية تدفع الطعام نحو المعدة.',
    question: 'ما اسم حركة العضلات التي تدفع الطعام في المريء؟',
    options: ['الحركة الدودية', 'الشهيق', 'القفز'],
    answer: 0,
    hint: 'اسمها يشبه حركة الدودة.',
  ),
  _Stage(
    organId: 'stomach',
    title: 'المحطة الثالثة: المعدة',
    story:
        'تخزّن المعدة الطعام مؤقتًا وتعصره بعضلاتها، وتخلطه بالعصارة المعدية التي فيها حمض الهيدروكلوريك وإنزيم البيبسين. '
        'تبدأ هنا عملية هضم البروتينات، ويتحول الطعام إلى سائل غليظ يسمى الكيموس.',
    question: 'ماذا تفرز المعدة لتبدأ هضم البروتينات؟',
    options: ['الصفراء', 'العصارة المعدية', 'اللعاب'],
    answer: 1,
    hint: 'اسمها مأخوذ من اسم العضو نفسه.',
  ),
  _Stage(
    organId: 'small',
    title: 'المحطة الرابعة: الأمعاء الدقيقة',
    story:
        'يخرج الكيموس إلى الأمعاء الدقيقة، فتصب فيه عصارة البنكرياس والصفراء القادمة من الكبد والمرارة لإكمال الهضم. '
        'وتغطي جدرانها زغابات صغيرة جدًا تمتص الغذاء المهضوم إلى الدم ليصل إلى كل خلايا جسمك.',
    question: 'أين يُمتص معظم الغذاء المهضوم؟',
    options: ['في المريء', 'في الأمعاء الدقيقة', 'في الفم'],
    answer: 1,
    hint: 'هناك زغابات كثيرة تزيد مساحة الامتصاص.',
  ),
  _Stage(
    organId: 'large',
    title: 'المحطة الخامسة: الأمعاء الغليظة',
    story:
        'تصل البقايا غير المهضومة إلى الأمعاء الغليظة، وهي أقصر من الدقيقة لكنها أعرض. '
        'تمتص منها الماء والأملاح، فتتحول إلى فضلات شبه صلبة، وتعيش فيها بكتيريا نافعة.',
    question: 'ماذا تمتص الأمعاء الغليظة من بقايا الطعام؟',
    options: ['الماء', 'البروتينات', 'الصفراء'],
    answer: 0,
    hint: 'بفضل ذلك تصبح الفضلات أقل سائلية.',
  ),
  _Stage(
    organId: 'rectum',
    title: 'المحطة السادسة: المستقيم وفتحة الشرج',
    story:
        'تنتقل الفضلات إلى المستقيم الذي يخزنها مؤقتًا. وعندما يمتلئ يشعر الإنسان بالحاجة إلى الإخراج، '
        'فتُطرد الفضلات من الجسم عبر فتحة الشرج التي تتحكم فيها عضلات عاصرة.',
    question: 'أين تُخزَّن الفضلات قبل طردها من الجسم؟',
    options: ['في المستقيم', 'في المعدة', 'في الكبد'],
    answer: 0,
    hint: 'هو آخر جزء قبل فتحة الشرج.',
  ),
];

const String _welcome =
    'مرحبًا بك في رحلة استكشافية مميزة داخل جسم الإنسان! هل تساءلت يومًا ماذا يحدث للطعام بعد تناوله؟ '
    'وكيف يستفيد جسمك منه؟ هيا نكتشف معًا أسرار الجهاز الهضمي ونتعرف على وظيفة كل عضو من أعضائه!';

const String _finale =
    'أحسنت! لقد أكملت رحلتك داخل الجهاز الهضمي، وأصبحت تعرف كيف يعمل جسم الإنسان ليستفيد من الطعام. '
    'أنت الآن مستكشف صغير لجسم الإنسان!';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  /// 0 = الترحيب، 1..6 = المحطات، 7 = الختام
  int _step = 0;
  int? _picked;
  bool _solved = false;

  @override
  void dispose() {
    Speaker.stop();
    super.dispose();
  }

  void _go(int step) {
    Speaker.stop();
    setState(() {
      _step = step;
      _picked = null;
      _solved = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('رحلة الطعام داخل جسم الإنسان'),
        titleTextStyle: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.ink,
        ),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              if (_step >= 1 && _step <= 6)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: (_step - 1) / 6),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, v, _) => LinearProgressIndicator(
                        value: v,
                        minHeight: 10,
                        backgroundColor: Colors.black12,
                        color: AppColors.coral,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(begin: const Offset(-0.05, 0), end: Offset.zero)
                          .animate(anim),
                      child: child,
                    ),
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: _page(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _page() {
    if (_step == 0) return _welcomePage();
    if (_step == 7) return _finalePage();
    return _stagePage(_stages[_step - 1]);
  }

  Widget _welcomePage() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            children: [
              const Icon(Icons.explore_rounded, size: 84, color: AppColors.teal),
              const SizedBox(height: 14),
              const Text(
                'رحلة الطعام داخل جسم الإنسان',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.tealDark),
              ),
              const SizedBox(height: 18),
              SectionCard(
                child: Column(
                  children: [
                    const Text(
                      _welcome,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, height: 1.8),
                    ),
                    const SizedBox(height: 12),
                    const SpeakButton(text: _welcome),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _go(1),
                  icon: const Icon(Icons.rocket_launch_rounded),
                  label: const Text('هيا نبدأ الرحلة'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stagePage(_Stage st) {
    final organ = organById(st.organId);
    final last = _step == 6;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.coral,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'المرحلة $_step من 6',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              st.title,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: AppColors.tealDark),
            ),
            const SizedBox(height: 12),
            OrganImage(organ: organ, height: 220, foodT: G.tMid(organ.id)),
            const SizedBox(height: 14),
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(st.story, style: const TextStyle(fontSize: 16.5, height: 1.8)),
                  const SizedBox(height: 12),
                  SpeakButton(text: '${st.title}. ${st.story}'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _questionCard(st),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _solved ? () => _go(_step + 1) : null,
              icon: Icon(last ? Icons.flag_rounded : Icons.arrow_back_rounded),
              label: Text(last ? 'إنهاء الرحلة' : 'المرحلة التالية'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _questionCard(_Stage st) {
    return SectionCard(
      color: const Color(0xFFFFF4DC),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.help_rounded, color: Color(0xFFD9962B)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  st.question,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, height: 1.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < st.options.length; i++) _option(st, i),
          if (_picked != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                _solved
                    ? 'أحسنت! إجابة صحيحة 🎉 يمكنك الانتقال إلى المرحلة التالية.'
                    : 'ليست هذه الإجابة. تلميح: ${st.hint} حاول مرة أخرى!',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  height: 1.6,
                  color: _solved ? AppColors.good : AppColors.bad,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _option(_Stage st, int i) {
    final picked = _picked == i;
    final correct = i == st.answer;
    Color bg = Colors.white;
    Color border = Colors.black12;
    if (picked && correct) {
      bg = const Color(0xFFDDF3E6);
      border = AppColors.good;
    } else if (picked) {
      bg = const Color(0xFFFBE0E0);
      border = AppColors.bad;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: border, width: picked ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: _solved
              ? null
              : () => setState(() {
                    _picked = i;
                    _solved = i == st.answer;
                  }),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    st.options[i],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
                if (picked)
                  Icon(
                    correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                    color: correct ? AppColors.good : AppColors.bad,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _finalePage() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.3, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.elasticOut,
                builder: (context, v, child) => Transform.scale(scale: v, child: child),
                child: const Icon(Icons.emoji_events_rounded, size: 110, color: AppColors.gold),
              ),
              const SizedBox(height: 12),
              SectionCard(
                child: Column(
                  children: [
                    const Text(
                      _finale,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, height: 1.8, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    const SpeakButton(text: _finale),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pushReplacement(context, fadeRoute(const QuizScreen())),
                  icon: const Icon(Icons.quiz_rounded),
                  label: const Text('اختبر معلوماتك الآن'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _go(0),
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('أعد الرحلة'),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('العودة إلى الرئيسية'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
