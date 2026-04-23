import 'package:flutter/material.dart';
import 'payment_receipt_screen.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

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
          "To'lovlar tarixi",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined,
                color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Qidiruv
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Qidiruv...',
                prefixIcon:
                    const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Filter tugmalari
          Container(
            color: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _FilterButton(label: 'Hammasi', isSelected: true),
                _FilterButton(label: 'Tushumlar', isSelected: false),
                _FilterButton(label: 'Chiqimlar', isSelected: false),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Tranzaksiyalar
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Bugun
                const Text(
                  'BUGUN',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                _HistoryItem(
                  icon: Icons.shopping_cart,
                  iconColor: Colors.orange,
                  title: 'Korzinka supermarket',
                  subtitle: '14:20 • Oziq-ovqat',
                  amount: '-145,000 so\'m',
                  isNegative: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const PaymentReceiptScreen(),
                      ),
                    );
                  },
                ),
                _HistoryItem(
                  icon: Icons.arrow_downward,
                  iconColor: Colors.green,
                  title: 'Oylik maosh',
                  subtitle: '10:05 • Tushum',
                  amount: '+ 8,500,000 so\'m',
                  isNegative: false,
                  onTap: () {},
                ),

                const SizedBox(height: 16),

                // Kecha
                const Text(
                  'KECHA',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                _HistoryItem(
                  icon: Icons.directions_car,
                  iconColor: Colors.blue,
                  title: 'Yandex Go',
                  subtitle: '22:15 • Transport',
                  amount: '-22,000 so\'m',
                  isNegative: true,
                  onTap: () {},
                ),
                _HistoryItem(
                  icon: Icons.phone_outlined,
                  iconColor: Colors.purple,
                  title: 'Sarkor Telecom',
                  subtitle: '18:40 • Kommunal',
                  amount: '-110,000 so\'m',
                  isNegative: true,
                  onTap: () {},
                ),
                _HistoryItem(
                  icon: Icons.credit_card,
                  iconColor: Colors.green,
                  title: "Karta orqali o'tkazma",
                  subtitle: "15:30 • O'tkazma",
                  amount: '+ 500,000 so\'m',
                  isNegative: false,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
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
              icon: Icon(Icons.payment_outlined), label: "To'lovlar"),
          BottomNavigationBarItem(
              icon: Icon(Icons.history), label: 'Tarix'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterButton({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFE85C1C)
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final bool isNegative;
  final VoidCallback onTap;

  const _HistoryItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isNegative,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style:
                          const TextStyle(fontWeight: FontWeight.w500)),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Text(
              amount,
              style: TextStyle(
                color: isNegative ? Colors.red : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}