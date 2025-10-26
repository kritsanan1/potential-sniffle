import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class ConnectSocialsScreen extends StatefulWidget {
  const ConnectSocialsScreen({super.key});

  @override
  State<ConnectSocialsScreen> createState() => _ConnectSocialsScreenState();
}

class _ConnectSocialsScreenState extends State<ConnectSocialsScreen> {
  final Map<String, bool> _connectedAccounts = {
    'Facebook': true,
    'Instagram': true,
    'Twitter': false,
    'LinkedIn': true,
    'TikTok': false,
    'YouTube': false,
    'Pinterest': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เชื่อมต่อบัญชีโซเชียล'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.info.withValues(alpha: 0.3),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.info),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'เชื่อมต่อบัญชีโซเชียลมีเดียของคุณเพื่อโพสต์เนื้อหาข้ามหลายแพลตฟอร์ม',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'บัญชีที่เชื่อมต่อแล้ว',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _SocialAccountCard(
              name: 'Facebook',
              username: '@johndoe',
              icon: Icons.facebook,
              color: AppColors.facebook,
              isConnected: _connectedAccounts['Facebook']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['Facebook'] = value);
              },
            ),
            const SizedBox(height: 12),
            _SocialAccountCard(
              name: 'Instagram',
              username: '@john.doe',
              icon: Icons.camera_alt,
              color: AppColors.instagram,
              isConnected: _connectedAccounts['Instagram']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['Instagram'] = value);
              },
            ),
            const SizedBox(height: 12),
            _SocialAccountCard(
              name: 'LinkedIn',
              username: 'John Doe',
              icon: Icons.business,
              color: AppColors.linkedin,
              isConnected: _connectedAccounts['LinkedIn']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['LinkedIn'] = value);
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'บัญชีที่ยังไม่ได้เชื่อมต่อ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _SocialAccountCard(
              name: 'Twitter',
              username: 'เชื่อมต่อเพื่อเริ่มใช้งาน',
              icon: Icons.tag,
              color: AppColors.twitter,
              isConnected: _connectedAccounts['Twitter']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['Twitter'] = value);
              },
            ),
            const SizedBox(height: 12),
            _SocialAccountCard(
              name: 'TikTok',
              username: 'เชื่อมต่อเพื่อเริ่มใช้งาน',
              icon: Icons.music_note,
              color: AppColors.tiktok,
              isConnected: _connectedAccounts['TikTok']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['TikTok'] = value);
              },
            ),
            const SizedBox(height: 12),
            _SocialAccountCard(
              name: 'YouTube',
              username: 'เชื่อมต่อเพื่อเริ่มใช้งาน',
              icon: Icons.play_circle,
              color: AppColors.youtube,
              isConnected: _connectedAccounts['YouTube']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['YouTube'] = value);
              },
            ),
            const SizedBox(height: 12),
            _SocialAccountCard(
              name: 'Pinterest',
              username: 'เชื่อมต่อเพื่อเริ่มใช้งาน',
              icon: Icons.push_pin,
              color: AppColors.pinterest,
              isConnected: _connectedAccounts['Pinterest']!,
              onToggle: (value) {
                setState(() => _connectedAccounts['Pinterest'] = value);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialAccountCard extends StatelessWidget {
  final String name;
  final String username;
  final IconData icon;
  final Color color;
  final bool isConnected;
  final ValueChanged<bool> onToggle;

  const _SocialAccountCard({
    required this.name,
    required this.username,
    required this.icon,
    required this.color,
    required this.isConnected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: isConnected
            ? Border.all(color: color.withValues(alpha: 0.3))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  username,
                  style: TextStyle(
                    fontSize: 13,
                    color: isConnected ? color : AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isConnected,
            onChanged: onToggle,
            activeTrackColor: color,
          ),
        ],
      ),
    );
  }
}
