import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      NotificationItem(
        icon: Icons.favorite,
        title: 'Sarah Johnson ถูกใจโพสต์ของคุณ',
        time: '5 นาทีที่แล้ว',
        isRead: false,
        color: AppColors.error,
      ),
      NotificationItem(
        icon: Icons.comment,
        title: 'Mike Chen แสดงความคิดเห็นในโพสต์ของคุณ',
        time: '15 นาทีที่แล้ว',
        isRead: false,
        color: AppColors.accentBlue,
      ),
      NotificationItem(
        icon: Icons.person_add,
        title: 'Emma Wilson เริ่มติดตามคุณ',
        time: '1 ชั่วโมงที่แล้ว',
        isRead: true,
        color: AppColors.success,
      ),
      NotificationItem(
        icon: Icons.schedule,
        title: 'โพสต์ของคุณถูกเผยแพร่ไปยัง Facebook แล้ว',
        time: '2 ชั่วโมงที่แล้ว',
        isRead: true,
        color: AppColors.info,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('การแจ้งเตือน'),
        actions: [
          TextButton(
            onPressed: () {
              // Mark all as read
            },
            child: const Text('อ่านทั้งหมด'),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          return _NotificationCard(notification: notifications[index]);
        },
      ),
    );
  }
}

class NotificationItem {
  final IconData icon;
  final String title;
  final String time;
  final bool isRead;
  final Color color;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.time,
    required this.isRead,
    required this.color,
  });
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem notification;

  const _NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: notification.isRead ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: notification.color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              notification.icon,
              color: notification.color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: notification.isRead ? FontWeight.normal : FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  notification.time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (!notification.isRead)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.accentBlue,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
