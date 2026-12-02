import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/logo.dart';
import 'info.dart';
import 'journey.dart';
import 'organs_hub.dart';
import 'quiz.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    const AppLogo(size: 128),
                    const SizedBox(height: 18),
                    const Text(
                      'رحلة داخل جسم الإنسان',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: AppColors.tealDark,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'اكتشف الجهاز الهضمي',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.coral,
                      ),
                    ),
                    const SizedBox(height: 18),
                    SectionCard(
                      child: const Text(
                        'هل تساءلت يومًا ماذا يحدث للطعام بعد أن تبتلعه؟ يمر الطعام برحلة مدهشة '
                        'عبر أنبوب طويل وأعضاء متعاونة تحوّله إلى طاقة ومواد تبني جسمك. '
                        'هيا ننطلق في هذه الرحلة معًا!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, height: 1.7),
                      ),
                    ),
                    const SizedBox(height: 22),
                    FadeSlideIn(
                      index: 0,
                      child: BigButton(
                        label: 'ابدأ الرحلة التعليمية',
                        sub: 'رحلة الطعام داخل جسم الإنسان',
                        icon: Icons.rocket_launch_rounded,
                        color: AppColors.teal,
                        onTap: () => Navigator.push(context, fadeRoute(const JourneyScreen())),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeSlideIn(
                      index: 1,
                      child: BigButton(
                        label: 'تعرف على أعضاء الجهاز الهضمي',
                        sub: 'رسم تفاعلي وأنشطة',
                        icon: Icons.touch_app_rounded,
                        color: const Color(0xFF3F7CAC),
                        onTap: () => Navigator.push(context, fadeRoute(const OrgansHub())),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeSlideIn(
                      index: 2,
                      child: BigButton(
                        label: 'اختبر معلوماتك',
                        sub: 'أسئلة متنوعة وتعزيز فوري',
                        icon: Icons.quiz_rounded,
                        color: AppColors.coral,
                        onTap: () => Navigator.push(context, fadeRoute(const QuizScreen())),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeSlideIn(
                      index: 3,
                      child: BigButton(
                        label: 'معلومات إضافية',
                        sub: 'هل تعلم؟ وعادات صحية',
                        icon: Icons.lightbulb_rounded,
                        color: const Color(0xFFD9962B),
                        onTap: () => Navigator.push(context, fadeRoute(const InfoScreen())),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
