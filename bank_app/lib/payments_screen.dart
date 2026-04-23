import 'package:flutter/material.dart';
import 'payment_amount_screen.dart';
import 'kommunal_screen.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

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
          "To'lovlar",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Qidiruv
            TextField(
              decoration: InputDecoration(
                hintText: 'Xizmatlarni qidirish',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Saqlangan to'lovlar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Saqlangan to'lovlar",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Hammasi',
                    style: TextStyle(color: Color(0xFFE85C1C)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _SavedPayment(
                    icon: Icons.phone_android,
                    label: 'Mening\nraqamim',
                    color: Colors.orange,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PaymentAmountScreen())),
                  ),
                  _SavedPayment(
                    icon: Icons.home_outlined,
                    label: 'Internet\nuy',
                    color: Colors.blue,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PaymentAmountScreen())),
                  ),
                  _SavedPayment(
                    icon: Icons.electric_bolt,
                    label: 'Elektr\nenergyia',
                    color: Colors.yellow.shade700,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PaymentAmountScreen())),
                  ),
                  _SavedPayment(
                    icon: Icons.water_drop_outlined,
                    label: "Suv to'lovi",
                    color: Colors.cyan,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const PaymentAmountScreen())),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Barcha xizmatlar',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const PaymentAmountScreen())),
                  child: _ServiceItem(
                    icon: Icons.cell_tower,
                    label: 'Mobil aloqa',
                    color: Colors.orange,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const KommunalScreen())),
                  child: _ServiceItem(
                    icon: Icons.home_work_outlined,
                    label: "Kommunal to'lovlar",
                    color: Colors.green,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const PaymentAmountScreen())),
                  child: _ServiceItem(
                    icon: Icons.wifi,
                    label: 'Internet xizmatlari',
                    color: Colors.blue,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const PaymentAmountScreen())),
                  child: _ServiceItem(
                    icon: Icons.tv_outlined,
                    label: 'Televideniye',
                    color: Colors.purple,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const PaymentAmountScreen())),
                  child: _ServiceItem(
                    icon: Icons.account_balance,
                    label: 'Davlat xizmatlari',
                    color: Colors.red,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const PaymentAmountScreen())),
                  child: _ServiceItem(
                    icon: Icons.volunteer_activism,
                    label: 'Xayriya',
                    color: Colors.pink,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFFE85C1C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Asosiy'),
          BottomNavigationBarItem(
              icon: Icon(Icons.payment_outlined), label: "To'lovlar"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined), label: 'Monitoring'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

class _SavedPayment extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SavedPayment({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ServiceItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}