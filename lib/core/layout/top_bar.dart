import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../../app/routes.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String userRole;
  final String userEmail;
  final int unreadNotifications;
  final VoidCallback? onRoleTap;

  const TopBar({
    super.key,
    this.title = 'LeMaSin',
    this.userRole = 'Student',
    this.userEmail = 'user@domain.ac.id',
    this.unreadNotifications = 2,
    this.onRoleTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    String initials = userEmail.isNotEmpty ? userEmail[0].toUpperCase() : 'U';
    if (userEmail.contains('@')) {
      final namePart = userEmail.split('@')[0];
      if (namePart.contains('.')) {
        final parts = namePart.split('.');
        if (parts.length >= 2 && parts[1].isNotEmpty) {
          initials = '${parts[0][0]}${parts[1][0]}'.toUpperCase();
        }
      }
    }

    return AppBar(
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        children: [
          // App Logo
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.school_rounded,
              size: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: AppTypography.brandTitle.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: AppColors.active,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '2026/2027 · Odd',
                      style: AppTypography.caption.copyWith(
                        fontSize: 9,
                        color: AppColors.darkSubtext,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Role Chip
        GestureDetector(
          onTap: onRoleTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.darkInputBg,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.darkBorder, width: 1),
            ),
            child: Text(
              userRole.toUpperCase(),
              style: AppTypography.eyebrow.copyWith(
                fontSize: 8,
                color: AppColors.selectedText,
              ),
            ),
          ),
        ),
        const SizedBox(width: 4),

        // Notification Bell Icon with Badge
        Stack(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              icon: const Icon(Icons.notifications_outlined, size: 20, color: AppColors.darkMuted),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.notifications);
              },
            ),
            if (unreadNotifications > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),

        // Avatar Initials
        Padding(
          padding: const EdgeInsets.only(right: 12, left: 2),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
            child: CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.iconBoxBlueBg,
              child: Text(
                initials,
                style: AppTypography.label.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.iconBoxBlueText,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
