import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profil',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profil header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=8',
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFFE85C1C),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Asilbek Xushvaqtov',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '+998 97 596 09 76',
                    style: TextStyle(color: Color.fromARGB(255, 158, 158, 158)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Asosiy sozlamalar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'ASOSIY SOZLAMALAR',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color.fromARGB(255, 5, 212, 227),
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  _ProfileItem(
                    icon: Icons.person_outline,
                    iconColor: const Color.fromARGB(255, 11, 11, 11),
                    title: "Shaxsiy ma'lumotlar",
                    subtitle: 'Ism, familiya va kontaktlar',
                    onTap: () {},
                  ),
                  _ProfileItem(
                    icon: Icons.security,
                    iconColor: const Color.fromARGB(255, 60, 0, 255),
                    title: 'Xavfsizlik',
                    subtitle: 'Biometrika, parolni o\'zgartirish',
                    onTap: () {},
                  ),
                  _ProfileItem(
                    icon: Icons.notifications_outlined,
                    iconColor: Colors.purple,
                    title: 'Bildirishnomalar',
                    subtitle: 'Xabarlar va eslatmalar',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Ilova sozlamalari
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'ILOVA',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color.fromARGB(255, 14, 13, 13),
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  _ProfileItem(
                    icon: Icons.language,
                    iconColor: Colors.green,
                    title: 'Ilova tili',
                    subtitle: 'O\'zbek tili tanlangan',
                    onTap: () {},
                  ),
                  _ProfileItem(
                    icon: Icons.help_outline,
                    iconColor: Colors.teal,
                    title: 'Yordam markazi',
                    subtitle: 'Savollar va qo\'llab-quvvatlash',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Chiqish tugmasi
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: _ProfileItem(
                icon: Icons.logout,
                iconColor: const Color.fromARGB(255, 146, 11, 1),
                title: 'Chiqish',
                subtitle: '',
                titleColor: const Color.fromARGB(255, 18, 4, 3),
                onTap: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        selectedItemColor: const Color(0xFFE85C1C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Asosiy'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined), label: 'Monitoring'),
          BottomNavigationBarItem(
              icon: Icon(Icons.credit_card_outlined), label: 'Kartalar'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color? titleColor;
  final VoidCallback onTap;

  const _ProfileItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: titleColor ?? Colors.black,
                    ),
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
            if (subtitle.isNotEmpty)
              const Icon(Icons.arrow_forward_ios,
                  size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}