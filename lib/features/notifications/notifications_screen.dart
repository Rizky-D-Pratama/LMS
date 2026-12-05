import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_card.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 'n1',
      'title': 'New Material Published',
      'message': 'Dr. Sinta Dewi added "Lecture 02 - Normalization Rules.pdf" to Database Systems.',
      'time': '2 hours ago',
      'isRead': false,
      'group': 'Today',
    },
    {
      'id': 'n2',
      'title': 'Assignment Deadline Reminder',
      'message': 'Assignment "Entity Relationship Diagram" is due tomorrow at 23:59.',
      'time': '5 hours ago',
      'isRead': false,
      'group': 'Today',
    },
    {
      'id': 'n3',
      'title': 'Grade Published',
      'message': 'Your submission for "Personal Portfolio HTML & CSS" has been graded: 92 / 100.',
      'time': 'Yesterday',
      'isRead': true,
      'group': 'Earlier',
    },
  ];

  void _markAllAsRead() {
    setState(() {
      for (var n in _notifications) {
        n['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: const Text('Mark All Read', style: TextStyle(color: AppColors.darkLink, fontSize: 11)),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: _notifications.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, idx) {
            final item = _notifications[idx];
            final bool isRead = item['isRead'] as bool;

            return AppCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isRead ? AppColors.darkInputBg : AppColors.iconBoxBlueBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.notifications_active_outlined,
                      size: 18,
                      color: isRead ? AppColors.darkMuted : AppColors.iconBoxBlueText,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(item['title'] as String, style: AppTypography.label.copyWith(color: Colors.white, fontSize: 13)),
                            if (!isRead) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(item['message'] as String, style: AppTypography.bodySmall.copyWith(color: AppColors.darkMuted, fontSize: 11)),
                        const SizedBox(height: 8),
                        Text(item['time'] as String, style: AppTypography.caption.copyWith(color: AppColors.darkSubtext, fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
