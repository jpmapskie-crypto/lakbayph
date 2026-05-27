import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/state/auth_store.dart';
import '../../core/state/notifications_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/gradient_button.dart';

/// Username-only sign-in. Each new account is granted 2 trip-planning
/// credits, consumed every time the AI plans a trip in the chat.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();

  @override
  void dispose() {
    _usernameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthStore>();
    final ok = await auth.signIn(_usernameCtrl.text.trim());
    if (!mounted) return;
    if (ok) {
      context.read<NotificationsStore>().setUser(auth.user?.id);
      await context.read<AppState>().markOnboarded();
      if (mounted) context.go('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not sign in. Try a different username.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthStore>();
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.emerald600.withValues(alpha: 0.85),
                    AppColors.sky500.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -120,
            right: -80,
            child: _GlowBlob(
              color: AppColors.sky300.withValues(alpha: 0.5),
              size: 320,
            ),
          ),
          Positioned(
            bottom: -100,
            left: -60,
            child: _GlowBlob(
              color: AppColors.emerald500.withValues(alpha: 0.4),
              size: 260,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenH,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: const Icon(LucideIcons.mapPin,
                            color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'LakbayPH',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                  const Text(
                    'Pick a username\nto get started.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                    ),
                  ).animate().fadeIn(duration: 500.ms).slideY(
                        begin: 0.2,
                        end: 0,
                        curve: Curves.easeOutCubic,
                        duration: 500.ms,
                      ),
                  const SizedBox(height: 12),
                  Text(
                    'No password, no email. Each account gets 2 free AI '
                    'trip-planning chats.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 14,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusXl),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusXl),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _usernameCtrl,
                                textInputAction: TextInputAction.go,
                                onFieldSubmitted: (_) => _submit(),
                                style: const TextStyle(color: AppColors.lightText),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  prefixIcon: const Icon(LucideIcons.user,
                                      color: AppColors.lightTextSecondary, size: 18),
                                  hintText: 'e.g. juan_traveler',
                                  hintStyle: const TextStyle(
                                      color: AppColors.lightTextSecondary),
                                  labelText: 'Username',
                                  labelStyle: const TextStyle(
                                      color: AppColors.lightTextSecondary),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 14),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusLg),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (v) {
                                  final s = v?.trim() ?? '';
                                  if (s.length < 2) {
                                    return 'At least 2 characters';
                                  }
                                  if (s.length > 50) {
                                    return 'Too long';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              GradientButton(
                                label: auth.isLoading
                                    ? 'Signing you in...'
                                    : 'Continue',
                                icon: LucideIcons.arrowRight,
                                onPressed: auth.isLoading ? null : _submit,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ).animate(delay: 250.ms).fadeIn(duration: 500.ms).slideY(
                        begin: 0.15,
                        end: 0,
                        curve: Curves.easeOutCubic,
                      ),
                  const SizedBox(height: AppSpacing.lg),
                  Center(
                    child: Text(
                      'New here? Just type any username — we will create the account for you.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}
