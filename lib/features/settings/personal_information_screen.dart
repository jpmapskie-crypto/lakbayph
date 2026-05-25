import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final _name = TextEditingController(text: 'Maria Santos');
  final _email = TextEditingController(text: 'maria@email.com');
  final _phone = TextEditingController(text: '+63 917 555 0123');
  final _address = TextEditingController(text: 'Quezon City, Metro Manila');
  bool _editing = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      backgroundColor: lk.canvas,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Personal Information'),
        actions: [
          TextButton(
            onPressed: () {
              if (_editing) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Profile updated'),
                  behavior: SnackBarBehavior.floating,
                ));
              }
              setState(() => _editing = !_editing);
            },
            child: Text(_editing ? 'Save' : 'Edit',
                style: const TextStyle(
                    color: AppColors.emerald600,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 16, AppSpacing.screenH, 32),
        children: [
          Center(
            child: Stack(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    gradient: AppColors.brandGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text('M',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
                if (_editing)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.emerald600,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(LucideIcons.camera,
                          size: 14, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _field('Full Name', _name, LucideIcons.user),
          _field('Email', _email, LucideIcons.mail,
              keyboardType: TextInputType.emailAddress),
          _field('Phone Number', _phone, LucideIcons.phone,
              keyboardType: TextInputType.phone),
          _field('Address', _address, LucideIcons.mapPin),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController c, IconData icon,
      {TextInputType? keyboardType}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.emerald600),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: c,
              enabled: _editing,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
                labelStyle: TextStyle(color: lk.textSecondary, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
