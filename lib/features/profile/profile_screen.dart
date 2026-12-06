import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/services/auth_service.dart';
import '../../app/routes.dart';

class ProfileScreen extends StatefulWidget {
  final String userEmail;
  final String userRole;

  const ProfileScreen({
    super.key,
    this.userEmail = 'user@domain.ac.id',
    this.userRole = 'Student',
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _selectedTheme = 'Dark';
  String _selectedLanguage = 'English';

  Future<void> _handleLogout() async {
    await AuthService.instance.signOut();
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logged out successfully.'),
        backgroundColor: AppColors.primary,
      ),
    );

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.welcome,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = AuthService.instance.currentUser;
    final String activeEmail = currentUser?.email ?? widget.userEmail;
    final metaName = currentUser?.userMetadata?['full_name'] as String?;
    final String activeName = (metaName != null && metaName.trim().isNotEmpty)
        ? metaName
        : (activeEmail.isNotEmpty && activeEmail.contains('@') ? activeEmail.split('@')[0] : 'Pengguna');

    final metaNim = (currentUser?.userMetadata?['nim'] as String?) ?? (currentUser?.userMetadata?['nip'] as String?);
    final String activeNim = (metaNim != null && metaNim.trim().isNotEmpty) ? metaNim : '-';

    final metaProdi = currentUser?.userMetadata?['program_studi'] as String?;
    final String activeProdi = (metaProdi != null && metaProdi.trim().isNotEmpty) ? metaProdi : '-';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Header Card
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.iconBoxBlueBg,
                  child: Text(
                    activeEmail.isNotEmpty ? activeEmail[0].toUpperCase() : 'U',
                    style: AppTypography.brandTitle.copyWith(fontSize: 24, color: AppColors.iconBoxBlueText),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activeName,
                        style: AppTypography.h2.copyWith(fontSize: 18, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activeEmail,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.blueChipBg,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.userRole.toUpperCase(),
                          style: AppTypography.eyebrow.copyWith(fontSize: 8, color: AppColors.blueChipText),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Official Identity Details (Read Only)
          Text('Official Identity (Read-Only)', style: AppTypography.h3.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildIdentityItem(
                  'Official Name',
                  activeName,
                ),
                const Divider(color: AppColors.darkBorder),
                _buildIdentityItem(
                  widget.userRole == 'Lecturer' ? 'Lecturer ID (NIP/NIDN)' : 'Student ID (NIM)',
                  activeNim,
                ),
                const Divider(color: AppColors.darkBorder),
                _buildIdentityItem(
                  'Department / Major',
                  activeProdi,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // App Settings & Preferences
          Text('App Preferences', style: AppTypography.h3.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.dark_mode_outlined, color: AppColors.selectedText),
                  title: const Text('Appearance', style: TextStyle(color: Colors.white, fontSize: 13)),
                  subtitle: Text('Current theme: $_selectedTheme', style: const TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                  trailing: DropdownButton<String>(
                    dropdownColor: AppColors.darkCard,
                    value: _selectedTheme,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: 'Dark', child: Text('Dark', style: TextStyle(color: Colors.white))),
                      DropdownMenuItem(value: 'Light', child: Text('Light', style: TextStyle(color: Colors.white))),
                      DropdownMenuItem(value: 'System', child: Text('System', style: TextStyle(color: Colors.white))),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedTheme = val);
                      }
                    },
                  ),
                ),
                const Divider(color: AppColors.darkBorder),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.language_outlined, color: AppColors.selectedText),
                  title: const Text('Language', style: TextStyle(color: Colors.white, fontSize: 13)),
                  subtitle: Text('Selected language: $_selectedLanguage', style: const TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                  trailing: DropdownButton<String>(
                    dropdownColor: AppColors.darkCard,
                    value: _selectedLanguage,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: 'English', child: Text('English', style: TextStyle(color: Colors.white))),
                      DropdownMenuItem(value: 'Indonesian', child: Text('Bahasa Indonesia', style: TextStyle(color: Colors.white))),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedLanguage = val);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Help & Utilities
          Text('Help & Support', style: AppTypography.h3.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.menu_book_outlined, color: AppColors.selectedText),
                  title: const Text('Manual Book & User Guide', style: TextStyle(color: Colors.white, fontSize: 13)),
                  subtitle: const Text('Access app usage tutorials and FAQ', style: TextStyle(color: AppColors.darkMuted, fontSize: 11)),
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.darkMuted),
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.manualBook);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Logout Button
          AppButton(
            text: 'Logout from App',
            variant: AppButtonVariant.outline,
            icon: Icons.logout_rounded,
            onPressed: _handleLogout,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildIdentityItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 12)),
          Text(value, style: AppTypography.label.copyWith(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}
