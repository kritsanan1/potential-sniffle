import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('การตั้งค่า'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'ทั่วไป',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _SettingsTile(
            icon: Icons.notifications,
            title: 'การแจ้งเตือน',
            subtitle: 'จัดการการแจ้งเตือนทั้งหมด',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.language,
            title: 'ภาษา',
            subtitle: 'ภาษาไทย',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.dark_mode,
            title: 'ธีม',
            subtitle: 'โหมดมืด',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          const Text(
            'บัญชี',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _SettingsTile(
            icon: Icons.lock,
            title: 'เปลี่ยนรหัสผ่าน',
            subtitle: 'อัปเดตรหัสผ่านของคุณ',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.security,
            title: 'ความปลอดภัย',
            subtitle: 'ตั้งค่าความปลอดภัย',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.privacy_tip,
            title: 'ความเป็นส่วนตัว',
            subtitle: 'จัดการความเป็นส่วนตัว',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          const Text(
            'ข้อมูลและสนับสนุน',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _SettingsTile(
            icon: Icons.help,
            title: 'ศูนย์ช่วยเหลือ',
            subtitle: 'คำถามที่พบบ่อย',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.description,
            title: 'ข้อกำหนดและนโยบาย',
            subtitle: 'ข้อกำหนดการใช้งาน',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.info,
            title: 'เกี่ยวกับ',
            subtitle: 'Version 1.0.0',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.accentBlue.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: AppColors.accentBlue,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}
