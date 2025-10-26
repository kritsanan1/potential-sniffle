import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('การสมัครสมาชิก'),
        backgroundColor: AppColors.primaryDark,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            const Text(
              'เลือกแผนที่เหมาะกับคุณ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'ปลดล็อกคุณสมบัติทั้งหมดและเพิ่มประสิทธิภาพการทำงานของคุณ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            _SubscriptionCard(
              title: 'แผนเริ่มต้น',
              price: '฿199/เดือน',
              features: const [
                'จัดการ 5 บัญชีโซเชียล',
                'กำหนดเวลา 100 โพสต์ต่อเดือน',
                'การวิเคราะห์ขั้นพื้นฐาน',
                'การสนับสนุนทางอีเมล',
              ],
              buttonText: 'เลือกแผนเริ่มต้น',
              isRecommended: false,
              onTap: () {},
            ),
            const SizedBox(height: 24),
            _SubscriptionCard(
              title: 'แผนโปร',
              price: '฿499/เดือน',
              features: const [
                'จัดการ 15 บัญชีโซเชียล',
                'ไม่จำกัดการกำหนดเวลาโพสต์',
                'การวิเคราะห์ขั้นสูง',
                'การสนับสนุนลำดับความสำคัญ',
                'การทำงานร่วมกันในทีม (สูงสุด 3 คน)',
              ],
              buttonText: 'เลือกแผนโปร',
              isRecommended: true,
              onTap: () {},
            ),
            const SizedBox(height: 24),
            _SubscriptionCard(
              title: 'แผนธุรกิจ',
              price: '฿999/เดือน',
              features: const [
                'จัดการบัญชีโซเชียลไม่จำกัด',
                'ไม่จำกัดการกำหนดเวลาโพสต์',
                'การวิเคราะห์และการรายงานขั้นสูง',
                'การสนับสนุนลูกค้าโดยเฉพาะ',
                'การทำงานร่วมกันในทีม (สูงสุด 10 คน)',
              ],
              buttonText: 'เลือกแผนธุรกิจ',
              isRecommended: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;
  final String buttonText;
  final bool isRecommended;
  final VoidCallback onTap;

  const _SubscriptionCard({
    required this.title,
    required this.price,
    required this.features,
    required this.buttonText,
    required this.isRecommended,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: isRecommended
            ? Border.all(color: AppColors.accentBlue, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.accentBlue.withOpacity(isRecommended ? 0.3 : 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accentBlue,
                  ),
                ),
                const SizedBox(height: 24),
                ...features.map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.accentGreen,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            feature,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isRecommended
                          ? AppColors.accentBlue
                          : AppColors.primaryDark,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isRecommended)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.accentBlue,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(12),
                  ),
                ),
                child: const Text(
                  'แนะนำ',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
