import 'package:flutter/material.dart';
import '../data/organs.dart';
import '../theme.dart';

/// لعبة التوصيل: اختر العضو ثم اضغط على وظيفته الصحيحة.
class MatchGame extends StatefulWidget {
  final List<String> ids;
  final void Function(int mistakes)? onFinished;

  const MatchGame({super.key, required this.ids, this.onFinished});

  @override
  State<MatchGame> createState() => _MatchGameState();
}

class _MatchGameState extends State<MatchGame> {
  late List<String> _organIds;
  late List<String> _funcIds;
  final Set<String> _matched = {};
  String? _selOrgan;
  String? _wrongOrgan;
  String? _wrongFunc;
  int _mistakes = 0;
  String _hint = 'اضغط على عضو، ثم اضغط على وظيفته.';

  @override
  void initState() {
    super.initState();
    _organIds = [...widget.ids]..shuffle();
    _funcIds = [...widget.ids]..shuffle();
  }

  void _tapOrgan(String id) {
    if (_matched.contains(id)) return;
    setState(() {
      _selOrgan = id;
      _hint = 'الآن اختر الوظيفة المناسبة لـ «${organById(id).name}».';
    });
  }

  void _tapFunc(String id) {
    if (_matched.contains(id)) return;
    if (_selOrgan == null) {
      setState(() => _hint = 'اختر العضو أولًا، ثم الوظيفة.');
      return;
    }
    final organ = _selOrgan!;
    if (organ == id) {
      setState(() {
        _matched.add(id);
        _selOrgan = null;
        _hint = 'أحسنت! توصيل صحيح ✔';
      });
      if (_matched.length == widget.ids.length) {
        widget.onFinished?.call(_mistakes);
      }
    } else {
      setState(() {
        _mistakes++;
        _wrongOrgan = organ;
        _wrongFunc = id;
        _hint = 'ليست هذه الوظيفة المناسبة، حاول مرة أخرى.';
      });
      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted) {
          setState(() {
            _wrongOrgan = null;
            _wrongFunc = null;
          });
        }
      });
    }
  }

  Widget _tile({
    required String text,
    required bool matched,
    required bool selected,
    required bool wrong,
    required VoidCallback onTap,
    Color? accent,
    bool bold = true,
  }) {
    Color bg = Colors.white;
    Color border = Colors.black12;
    if (matched) {
      bg = const Color(0xFFDDF3E6);
      border = AppColors.good;
    } else if (wrong) {
      bg = const Color(0xFFFBE0E0);
      border = AppColors.bad;
    } else if (selected) {
      bg = AppColors.mint;
      border = AppColors.teal;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: selected || matched || wrong ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 72),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            alignment: Alignment.center,
            child: Row(
              children: [
                if (matched)
                  const Padding(
                    padding: EdgeInsetsDirectional.only(end: 6),
                    child: Icon(Icons.check_circle_rounded, color: AppColors.good, size: 20),
                  ),
                Expanded(
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: bold ? 16 : 13.5,
                      fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Container(
            key: ValueKey(_hint),
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              _hint,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text('العضو', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.teal)),
                  ),
                  for (final id in _organIds)
                    _tile(
                      text: organById(id).name,
                      matched: _matched.contains(id),
                      selected: _selOrgan == id,
                      wrong: _wrongOrgan == id,
                      onTap: () => _tapOrgan(id),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text('الوظيفة', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.coral)),
                  ),
                  for (final id in _funcIds)
                    _tile(
                      text: organById(id).matchText,
                      matched: _matched.contains(id),
                      selected: false,
                      wrong: _wrongFunc == id,
                      bold: false,
                      onTap: () => _tapFunc(id),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
