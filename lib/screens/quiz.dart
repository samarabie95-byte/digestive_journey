import 'dart:math';
import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/match_game.dart';

const List<String> _praise = [
  'أحسنت! إجابة صحيحة 🎉',
  'ممتاز! أنت مستكشف رائع ⭐',
  'رائع جدًا! استمر هكذا 👏',
  'عمل مذهل! معلوماتك قوية 🌟',
];

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Random _rnd = Random();
  late List<Question> _qs;
  int _i = 0;
  int _score = 0;
  int _attempts = 0;
  int? _picked;
  bool _matchDone = false;
  int _matchMistakes = 0;
  String _msg = '';
  bool _finished = false;

  Question get _q => _qs[_i];

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _qs = buildQuiz();
    _i = 0;
    _score = 0;
    _finished = false;
    _resetQ();
  }

  void _resetQ() {
    _attempts = 0;
    _picked = null;
    _matchDone = false;
    _matchMistakes = 0;
    _msg = '';
  }

  bool get _answered => _q.type == QType.match ? _matchDone : _picked != null;

  bool get _correct =>
      _q.type == QType.match ? _matchMistakes == 0 : _picked == _q.answer;

  void _pick(int idx) {
    if (_picked != null) return;
    setState(() {
      _picked = idx;
      if (idx == _q.answer) {
        _msg = _praise[_rnd.nextInt(_praise.length)];
        if (_attempts == 0) _score++;
      }
    });
  }

  void _retry() => setState(() {
        _attempts++;
        _picked = null;
      });

  void _next() {
    setState(() {
      if (_i == _qs.length - 1) {
        _finished = true;
      } else {
        _i++;
        _resetQ();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اختبر معلوماتك')),
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: _finished ? _result() : _questionView(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _questionView() {
    final q = _q;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      children: [
        Row(
          children: [
            Text('السؤال ${_i + 1} من ${_qs.length}',
                style: const TextStyle(fontWeight: FontWeight.w800)),
            const Spacer(),
            const Icon(Icons.star_rounded, color: AppColors.gold),
            const SizedBox(width: 4),
            Text('$_score', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: (_i + (_answered ? 1 : 0)) / _qs.length),
            duration: const Duration(milliseconds: 400),
            builder: (context, v, _) => LinearProgressIndicator(
              value: v,
              minHeight: 10,
              backgroundColor: Colors.black12,
              color: AppColors.coral,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.mint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            q.type == QType.mcq
                ? 'اختيار من متعدد'
                : q.type == QType.tf
                    ? 'صح أم خطأ'
                    : 'توصيل',
            style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.tealDark),
          ),
        ),
        const SizedBox(height: 10),
        SectionCard(
          child: Text(
            q.text,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, height: 1.6),
          ),
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: KeyedSubtree(
            key: ValueKey('q$_i-$_attempts'),
            child: q.type == QType.match
                ? MatchGame(
                    key: ValueKey('m$_i'),
                    ids: q.pairIds,
                    onFinished: (m) => setState(() {
                      _matchDone = true;
                      _matchMistakes = m;
                      if (m == 0) {
                        _score++;
                        _msg = _praise[_rnd.nextInt(_praise.length)];
                      }
                    }),
                  )
                : Column(
                    children: [
                      for (int k = 0; k < q.options.length; k++) _option(q, k),
                    ],
                  ),
          ),
        ),
        if (_answered) ...[
          const SizedBox(height: 8),
          _feedback(q),
        ],
      ],
    );
  }

  Widget _option(Question q, int k) {
    final picked = _picked == k;
    final correct = k == q.answer;
    Color bg = Colors.white;
    Color border = Colors.black12;
    IconData? icon;
    Color? iconColor;
    if (picked && correct) {
      bg = const Color(0xFFDDF3E6);
      border = AppColors.good;
      icon = Icons.check_circle_rounded;
      iconColor = AppColors.good;
    } else if (picked) {
      bg = const Color(0xFFFBE0E0);
      border = AppColors.bad;
      icon = Icons.cancel_rounded;
      iconColor = AppColors.bad;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border, width: picked ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _picked == null ? () => _pick(k) : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    q.options[k],
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                ),
                if (icon != null) Icon(icon, color: iconColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _feedback(Question q) {
    final ok = _correct;
    final isMatch = q.type == QType.match;
    String body;
    if (isMatch) {
      body = ok
          ? '$_msg\nوصّلت كل الأعضاء بوظائفها من المحاولة الأولى.'
          : 'أكملت التوصيل بعد $_matchMistakes محاولة خاطئة. لا بأس، فالأخطاء تساعدنا على التعلم!';
    } else if (ok) {
      body = '$_msg\n${q.explanation}';
    } else {
      body = 'ليست هذه الإجابة الصحيحة.\n'
          'الإجابة الصحيحة هي: «${q.options[q.answer]}»\n${q.explanation}';
    }
    return SectionCard(
      color: ok ? const Color(0xFFDDF3E6) : const Color(0xFFFFF1D6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                ok ? Icons.celebration_rounded : Icons.lightbulb_rounded,
                color: ok ? AppColors.good : const Color(0xFFD9962B),
                size: 30,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  body,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (!ok && !isMatch)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('حاول مرة أخرى'),
                  ),
                ),
              if (!ok && !isMatch) const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _next,
                  icon: Icon(_i == _qs.length - 1 ? Icons.emoji_events_rounded : Icons.arrow_back_rounded),
                  label: Text(_i == _qs.length - 1 ? 'عرض النتيجة' : 'التالي'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _result() {
    final total = _qs.length;
    final pct = _score / total;
    final stars = pct >= 0.85 ? 3 : pct >= 0.6 ? 2 : pct >= 0.3 ? 1 : 0;
    final String title;
    final String sub;
    if (pct >= 0.9) {
      title = 'مستكشف مبدع! 🏆';
      sub = 'معلوماتك عن الجهاز الهضمي ممتازة.';
    } else if (pct >= 0.7) {
      title = 'أحسنت! 🎉';
      sub = 'أنت على الطريق الصحيح، راجع الأسئلة التي أخطأت فيها.';
    } else if (pct >= 0.5) {
      title = 'جيد! 👍';
      sub = 'جرّب الرحلة التعليمية مرة أخرى ثم أعد الاختبار.';
    } else {
      title = 'لا بأس، حاول مجددًا 💪';
      sub = 'ابدأ بالرحلة التعليمية وتعرّف على الأعضاء ثم أعد المحاولة.';
    }
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int s = 0; s < 3; s++)
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: Duration(milliseconds: 500 + s * 250),
                    curve: Curves.elasticOut,
                    builder: (context, v, child) => Transform.scale(scale: v, child: child),
                    child: Icon(
                      s < stars ? Icons.star_rounded : Icons.star_border_rounded,
                      size: 64,
                      color: AppColors.gold,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.tealDark)),
            const SizedBox(height: 10),
            SectionCard(
              child: Column(
                children: [
                  Text(
                    'عدد الإجابات الصحيحة من المحاولة الأولى',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: AppColors.ink.withValues(alpha: 0.7)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$_score من $total',
                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: AppColors.coral),
                  ),
                  const SizedBox(height: 6),
                  Text(sub,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, height: 1.6, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => setState(_start),
                icon: const Icon(Icons.replay_rounded),
                label: const Text('إعادة الاختبار'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.home_rounded),
                label: const Text('العودة إلى الرئيسية'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
