import 'package:flutter/material.dart';

class ProcessScreen extends StatelessWidget {
  const ProcessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Jarayon xaritasi',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 1 - Muvaffaqiyatli yakunlash
            _ProcessItem(
              color: const Color(0xFFFFF0EB),
              borderColor: const Color(0xFFE85C1C),
              icon: Icons.check_circle,
              iconColor: const Color(0xFFE85C1C),
              title: 'Muvaffaqiyatli yakunlash',
              description:
                  'Amaliyot muvaffaqiyatli bajarildi. Endi tizim ma\'lumotlarni sinxronlashga va asosiy dashboardga qaytishga tayyor.',
              isCompleted: true,
              lineColor: const Color(0xFFE85C1C),
            ),

            // 2 - Yakuniy holat
            _ProcessItem(
              color: Colors.white,
              borderColor: const Color(0xFFE85C1C),
              icon: Icons.check_circle_outline,
              iconColor: const Color(0xFFE85C1C),
              title: 'Yakuniy holat',
              description:
                  'Ekran 9 va Ekran 5 muvaffaqiyatli yakunlandi.',
              badge: 'BAJARILDI',
              badgeColor: Colors.green,
              isCompleted: true,
              lineColor: Colors.grey.shade300,
            ),

            // 3 - Amalni tasdiqlash
            _ProcessItem(
              color: Colors.white,
              borderColor: Colors.grey.shade300,
              icon: Icons.sync,
              iconColor: Colors.grey,
              title: 'Amalni tasdiqlash',
              description:
                  "'Asosiy ekranga qaytish' tugmasi bosilganda jarayon yangilanadi.",
              isCompleted: false,
              lineColor: Colors.grey.shade300,
            ),

            // 4 - Sinxronizatsiya
            _ProcessItem(
              color: Colors.white,
              borderColor: Colors.grey.shade300,
              icon: Icons.sync,
              iconColor: Colors.grey,
              title: 'Sinxronizatsiya',
              description:
                  "Ma'lumotlar server bilan bog'lanib, kesh tozalanadi va yangi ma'lumotlar yuklanadi.",
              progress: 0.67,
              isCompleted: false,
              lineColor: Colors.grey.shade300,
            ),

            // 5 - Asosiy Dashboard
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE85C1C),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.qr_code,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Asosiy Dashboard',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Siz Ekran 4 ga yo\'naltirildinngiz. Barcha ma\'lumotlar yangilandi.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Asosiy ekranga qaytish tugmasi
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE85C1C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Asosiy ekranga qaytish',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFFE85C1C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Asosiy'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined), label: 'Tanil'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined), label: 'Xarita'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

class _ProcessItem extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final String? badge;
  final Color? badgeColor;
  final bool isCompleted;
  final Color lineColor;
  final double? progress;

  const _ProcessItem({
    required this.color,
    required this.borderColor,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.lineColor,
    this.badge,
    this.badgeColor,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Chiziq va icon
        Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: 2),
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            Container(
              width: 2,
              height: 80,
              color: lineColor,
            ),
          ],
        ),

        const SizedBox(width: 16),

        // Kontent
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color == Colors.white
                  ? Colors.grey.shade50
                  : color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badge!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 13, height: 1.5),
                ),
                if (progress != null) ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade200,
                    color: const Color(0xFFE85C1C),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${(progress! * 100).toInt()}%',
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}