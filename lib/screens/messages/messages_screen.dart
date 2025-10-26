import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'chat_detail_screen.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  String _selectedFilter = 'ทั้งหมด';
  final TextEditingController _searchController = TextEditingController();

  final List<MessageThread> _messages = [
    MessageThread(
      name: 'Sarah Johnson',
      platform: 'Facebook',
      lastMessage: 'Thank you for the amazing content!',
      time: '5 min',
      unreadCount: 2,
      avatar: '👩',
    ),
    MessageThread(
      name: 'Mike Chen',
      platform: 'Instagram',
      lastMessage: 'When will you post the next tutorial?',
      time: '15 min',
      unreadCount: 0,
      avatar: '👨',
    ),
    MessageThread(
      name: 'Emma Wilson',
      platform: 'Twitter',
      lastMessage: 'I loved your recent post about social media...',
      time: '1 hour',
      unreadCount: 1,
      avatar: '👩‍💼',
    ),
    MessageThread(
      name: 'David Lee',
      platform: 'LinkedIn',
      lastMessage: 'Would love to collaborate with you',
      time: '2 hours',
      unreadCount: 0,
      avatar: '👨‍💼',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ข้อความ',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const Text(
                            'จัดการข้อความจากทุกแพลตฟอร์ม',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.filter_list),
                        onPressed: _showFilterDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Search Bar
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'ค้นหาข้อความ...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: AppColors.cardDark,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Filter Chips
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _FilterChip(
                    label: 'ทั้งหมด',
                    isSelected: _selectedFilter == 'ทั้งหมด',
                    count: _messages.length,
                    onTap: () => setState(() => _selectedFilter = 'ทั้งหมด'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'ยังไม่ได้อ่าน',
                    isSelected: _selectedFilter == 'ยังไม่ได้อ่าน',
                    count: _messages.where((m) => m.unreadCount > 0).length,
                    onTap: () => setState(() => _selectedFilter = 'ยังไม่ได้อ่าน'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Facebook',
                    isSelected: _selectedFilter == 'Facebook',
                    count: _messages.where((m) => m.platform == 'Facebook').length,
                    onTap: () => setState(() => _selectedFilter = 'Facebook'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Instagram',
                    isSelected: _selectedFilter == 'Instagram',
                    count: _messages.where((m) => m.platform == 'Instagram').length,
                    onTap: () => setState(() => _selectedFilter = 'Instagram'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Twitter',
                    isSelected: _selectedFilter == 'Twitter',
                    count: _messages.where((m) => m.platform == 'Twitter').length,
                    onTap: () => setState(() => _selectedFilter = 'Twitter'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Messages List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: _messages.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return _MessageThreadCard(
                    message: message,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatDetailScreen(thread: message),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        title: const Text('กรองข้อความ'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('ทั้งหมด'),
              value: 'ทั้งหมด',
              groupValue: _selectedFilter,
              onChanged: (value) {
                setState(() => _selectedFilter = value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('ยังไม่ได้อ่าน'),
              value: 'ยังไม่ได้อ่าน',
              groupValue: _selectedFilter,
              onChanged: (value) {
                setState(() => _selectedFilter = value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }
}

class MessageThread {
  final String name;
  final String platform;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String avatar;

  MessageThread({
    required this.name,
    required this.platform,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.avatar,
  });
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final int count;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentBlue : AppColors.cardDark,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
            ),
            if (count > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.3)
                      : AppColors.accentBlue.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : AppColors.accentBlue,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MessageThreadCard extends StatelessWidget {
  final MessageThread message;
  final VoidCallback onTap;

  const _MessageThreadCard({
    required this.message,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.unreadCount > 0
              ? AppColors.cardLight
              : AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: message.unreadCount > 0
              ? Border.all(
                  color: AppColors.accentBlue.withValues(alpha: 0.3),
                )
              : null,
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.accentBlue.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  message.avatar,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Message Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          message.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        message.time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _getPlatformColor(message.platform).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          message.platform,
                          style: TextStyle(
                            fontSize: 10,
                            color: _getPlatformColor(message.platform),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          message.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: message.unreadCount > 0
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Unread Badge
            if (message.unreadCount > 0)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.accentBlue,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  message.unreadCount.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getPlatformColor(String platform) {
    switch (platform) {
      case 'Facebook':
        return AppColors.facebook;
      case 'Instagram':
        return AppColors.instagram;
      case 'Twitter':
        return AppColors.twitter;
      case 'LinkedIn':
        return AppColors.linkedin;
      default:
        return AppColors.accentBlue;
    }
  }
}
