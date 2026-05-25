import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/gradient_button.dart';

class _Slide {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<Color> gradient;
  const _Slide(this.icon, this.title, this.subtitle, this.gradient);
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  final _slides = const [
    _Slide(
      Icons.wc_rounded,
      'Find clean CRs in seconds',
      'Comfort Score™ shows you the cleanest restrooms nearby — verified by the community.',
      [Color(0xFF0E8F6E), Color(0xFF3FA8FF)],
    ),
    _Slide(
      LucideIcons.sparkles,
      'Your Taglish travel buddy',
      'Ask our AI: "May murang kainan ba sa Cubao?" — get instant, route-aware answers.',
      [Color(0xFF3FA8FF), Color(0xFF8B5CF6)],
    ),
    _Slide(
      LucideIcons.wifiOff,
      'Works pati sa probinsya',
      'Offline-first maps, restrooms and gas — ready before bagyo or signal drops.',
      [Color(0xFF14A37D), Color(0xFFEAB308)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _finish,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: AppColors.emerald600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) => _SlideView(slide: _slides[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xl2,
                vertical: AppSpacing.lg,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: i == _index ? 28 : 8,
                    decoration: BoxDecoration(
                      color: i == _index
                          ? AppColors.emerald600
                          : lk.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl2,
                0,
                AppSpacing.xl2,
                AppSpacing.xl,
              ),
              child: GradientButton(
                label: _index == _slides.length - 1 ? 'Get Started' : 'Next',
                icon: LucideIcons.arrowRight,
                onPressed: () {
                  if (_index == _slides.length - 1) {
                    _finish();
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _finish() async {
    if (!mounted) return;
    context.go('/login');
  }
}

class _SlideView extends StatelessWidget {
  final _Slide slide;
  const _SlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: slide.gradient,
              ),
              borderRadius: BorderRadius.circular(56),
              boxShadow: [
                BoxShadow(
                  color: slide.gradient.first.withValues(alpha: 0.4),
                  blurRadius: 36,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Icon(slide.icon, size: 92, color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.xl3),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            slide.subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: lk.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }
}
