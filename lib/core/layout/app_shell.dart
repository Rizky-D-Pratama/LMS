import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'top_bar.dart';
import 'bottom_nav.dart';

class AppShell extends StatelessWidget {
  final Widget body;
  final int currentBottomIndex;
  final ValueChanged<int>? onBottomTap;
  final String title;
  final String userRole;
  final String userEmail;

  const AppShell({
    super.key,
    required this.body,
    this.currentBottomIndex = 0,
    this.onBottomTap,
    this.title = 'LeMaSin',
    this.userRole = 'Student',
    this.userEmail = 'user@domain.ac.id',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: TopBar(
        title: title,
        userRole: userRole,
        userEmail: userEmail,
      ),
      body: SafeArea(
        child: body,
      ),
      bottomNavigationBar: onBottomTap != null
          ? BottomNav(
              currentIndex: currentBottomIndex,
              onTap: onBottomTap!,
            )
          : null,
    );
  }
}
