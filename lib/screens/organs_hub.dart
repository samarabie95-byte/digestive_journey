import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../data/organs.dart';
import '../services/speaker.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/digestive_diagram.dart';
import '../widgets/digestive_painter.dart';
import '../widgets/match_game.dart';
import '../widgets/organ_image.dart';

/// شاشة الأعضاء: ثلاث تبويبات (استكشاف، ترتيب، توصيل).
class OrgansHub extends StatelessWidget {
  const OrgansHub({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        extendBodyBehindAppBar: false,
        appBar: AppBar(
          title: const Text('أعضاء الجهاز الهضمي'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'استكشف'),
              Tab(text: 'رتّب'),
              Tab(text: 'وصّل'),
            ],
          ),
        ),
        body: AppBackground(
          child: SafeArea(
            top: false,
            child: const TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                OrgansExplorer(),
                OrderActivity(),
                MatchActivity(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// استكشاف
// ---------------------------------------------------------------------------

class OrgansExplorer extends StatefulWidget {
  const OrgansExplorer({super.key});

  @override
  State<OrgansExplorer> createState() => _OrgansExplorerState();
}

class _OrgansExplorerState extends State<OrgansExplorer>
    with SingleTickerProviderStateMixin {
  String? _selected;
  late final AnimationController _food = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  );

  @override
  void initState() {
    super.initState();
    _food.addListener(_onTick);
    _food.addStatusListener((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _food.dispose();
    Speaker.stop();
    super.dispose();
  }

  void _onTick() {
    final o = G.organAt(_food.value);
    if (o != _selected) setState(() => _selected = o);
  }

  void _toggleFood() {
    if (_food.isAnimating) {
      _food.stop();
    } else {
      if (_food.value >= 1) _food.value = 0;
      _food.forward();
    }
    setState(() {});
  }

  void _select(String id) {
    _food.stop();
    Speaker.stop();
    setState(() => _selected = id);
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final playing = _food.isAnimating;
    final organ = _selected == null ? null : organById(_selected!);
    return Column(
      children: [
        SizedBox(
          height: math.min(h * 0.37, 380),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Center(
              child: AnimatedBuilder(
                animation: _food,
                builder: (context, _) {
                  final showFood = _food.isAnimating || (_food.value > 0 && _food.value < 1);
                  return DigestiveDiagram(
                    selected: _selected,
                    foodT: showFood ? _food.value : null,
                    hints: _selected == null,
                    onTap: _select,
                  );
                },
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _toggleFood,
              icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
              label: Text(playing ? 'إيقاف مؤقت' : 'تتبّع رحلة الطعام'),
            ),
          ),
        ),
        SizedBox(
          height: 46,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: organs.length,
            separatorBuilder: (context, i) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final o = organs[i];
              return ChoiceChip(
                label: Text(o.name),
                avatar: Icon(o.icon, size: 18, color: _selected == o.id ? Colors.white : o.color),
                selected: _selected == o.id,
                selectedColor: AppColors.teal,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: _selected == o.id ? Colors.white : AppColors.ink,
                ),
                showCheckmark: false,
                onSelected: (_) => _select(o.id),
              );
            },
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: organ == null
                ? const _PromptCard(key: ValueKey('prompt'))
                : _OrganDetails(key: ValueKey(organ.id), organ: organ),
          ),
        ),
      ],
    );
  }
}

class _PromptCard extends StatelessWidget {
  const _PromptCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'اضغط على أي عضو في الرسم لتتعرف عليه، أو اضغط «تتبّع رحلة الطعام» لترى الطعام يسير في الجهاز الهضمي.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, height: 1.7, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _OrganDetails extends StatelessWidget {
  final Organ organ;
  const _OrganDetails({super.key, required this.organ});

  Widget _block(IconData icon, String title, String text, Color c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: c.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, size: 20, color: c),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w900, color: c)),
                const SizedBox(height: 2),
                Text(text, style: const TextStyle(fontSize: 15.5, height: 1.65)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: organ.color.withValues(alpha: 0.2),
                    child: Icon(organ.icon, color: organ.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      organ.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                  ),
                  if (!organ.main)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text('عضو مساعد',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              OrganImage(organ: organ, height: 190, foodT: G.tMid(organ.id)),
              const SizedBox(height: 16),
              _block(Icons.place_rounded, 'مكانه في الجسم', organ.location, AppColors.teal),
              _block(Icons.bolt_rounded, 'وظيفته', organ.function, AppColors.coral),
              _block(Icons.route_rounded, 'دوره في الهضم', organ.role, const Color(0xFF3F7CAC)),
              _block(Icons.lightbulb_rounded, 'هل تعلم؟', organ.fact, const Color(0xFFD9962B)),
              SpeakButton(text: organ.speech),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// نشاط الترتيب
// ---------------------------------------------------------------------------

class OrderActivity extends StatefulWidget {
  const OrderActivity({super.key});

  @override
  State<OrderActivity> createState() => _OrderActivityState();
}

class _OrderActivityState extends State<OrderActivity> {
  late List<String> _items;
  bool _checked = false;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _shuffle();
  }

  void _shuffle() {
    _items = [...mainOrder];
    do {
      _items.shuffle();
    } while (listEquals(_items, mainOrder));
    _checked = false;
    _revealed = false;
  }

  int get _correctCount {
    int n = 0;
    for (int i = 0; i < _items.length; i++) {
      if (_items[i] == mainOrder[i]) n++;
    }
    return n;
  }

  bool get _allRight => _correctCount == mainOrder.length;

  @override
  Widget build(BuildContext context) {
    final shown = _revealed ? mainOrder : _items;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        SectionCard(
          color: AppColors.mint,
          child: const Text(
            'رتّب الأعضاء بحسب مرور الطعام بها، من الفم حتى نهاية القناة الهضمية. '
            'اضغط على أيقونة السحب واسحب البطاقة إلى مكانها.',
            style: TextStyle(fontSize: 15.5, height: 1.65, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        ReorderableListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          onReorder: _revealed
              ? (a, b) {}
              : (oldI, newI) {
                  setState(() {
                    if (newI > oldI) newI--;
                    final it = _items.removeAt(oldI);
                    _items.insert(newI, it);
                    _checked = false;
                  });
                },
          children: [
            for (int i = 0; i < shown.length; i++)
              _tile(shown[i], i),
          ],
        ),
        const SizedBox(height: 14),
        if (_checked && !_revealed) _result(),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _revealed ? null : () => setState(() => _checked = true),
                icon: const Icon(Icons.check_rounded),
                label: const Text('تحقق'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => setState(_shuffle),
                icon: const Icon(Icons.shuffle_rounded),
                label: const Text('خلط جديد'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (!_revealed)
          TextButton(
            onPressed: () => setState(() => _revealed = true),
            child: const Text('أرني الترتيب الصحيح'),
          ),
      ],
    );
  }

  Widget _tile(String id, int index) {
    final o = organById(id);
    Color border = Colors.black12;
    Color bg = Colors.white;
    if (_revealed) {
      border = AppColors.teal;
      bg = AppColors.mint;
    } else if (_checked) {
      final ok = mainOrder[index] == id;
      border = ok ? AppColors.good : AppColors.bad;
      bg = ok ? const Color(0xFFDDF3E6) : const Color(0xFFFBE0E0);
    }
    return Container(
      key: ValueKey('ord_$id'),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border, width: _checked || _revealed ? 2 : 1),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: o.color.withValues(alpha: 0.2),
          child: Text(
            '${index + 1}',
            style: TextStyle(fontWeight: FontWeight.w900, color: Color.lerp(o.color, Colors.black, 0.3)),
          ),
        ),
        title: Text(o.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        trailing: _revealed
            ? Icon(o.icon, color: o.color)
            : ReorderableDragStartListener(
                index: index,
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.drag_indicator_rounded, size: 28),
                ),
              ),
      ),
    );
  }

  Widget _result() {
    final ok = _allRight;
    return SectionCard(
      color: ok ? const Color(0xFFDDF3E6) : const Color(0xFFFFF1D6),
      child: Row(
        children: [
          Icon(
            ok ? Icons.emoji_events_rounded : Icons.info_rounded,
            color: ok ? AppColors.good : const Color(0xFFD9962B),
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              ok
                  ? 'أحسنت! رتّبت الأعضاء ترتيبًا صحيحًا تمامًا. أنت مستكشف ماهر! 🎉'
                  : 'وضعت $_correctCount من ${mainOrder.length} في مكانها الصحيح. '
                      'لا بأس، غيّر الترتيب وحاول مرة أخرى!',
              style: const TextStyle(fontWeight: FontWeight.w800, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// نشاط التوصيل
// ---------------------------------------------------------------------------

class MatchActivity extends StatefulWidget {
  const MatchActivity({super.key});

  @override
  State<MatchActivity> createState() => _MatchActivityState();
}

class _MatchActivityState extends State<MatchActivity> {
  int _round = 0;
  late List<String> _ids;
  int? _mistakes;

  @override
  void initState() {
    super.initState();
    _newRound(first: true);
  }

  void _newRound({bool first = false}) {
    final all = organs.map((o) => o.id).toList()..shuffle();
    _ids = all.take(5).toList();
    _mistakes = null;
    if (!first) _round++;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        MatchGame(
          key: ValueKey(_round),
          ids: _ids,
          onFinished: (m) => setState(() => _mistakes = m),
        ),
        const SizedBox(height: 8),
        if (_mistakes != null)
          SectionCard(
            color: const Color(0xFFDDF3E6),
            child: Text(
              _mistakes == 0
                  ? 'ممتاز! وصّلت كل الأعضاء من المحاولة الأولى 🌟'
                  : 'أحسنت! أكملت التوصيل بعد $_mistakes محاولة خاطئة. كرّر الجولة لتتقن أكثر!',
              style: const TextStyle(fontWeight: FontWeight.w800, height: 1.6),
            ),
          ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => setState(_newRound),
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('جولة جديدة'),
        ),
      ],
    );
  }
}
