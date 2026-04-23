import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String enteredCode = '';

  void _onNumberTap(String number) {
    if (enteredCode.length < 4) {
      setState(() {
        enteredCode += number;
      });
    }
  }

  void _onDelete() {
    if (enteredCode.isNotEmpty) {
      setState(() {
        enteredCode = enteredCode.substring(0, enteredCode.length - 1);
      });
    }
  }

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
          'Xavfsizlik va Tasdiqlash',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 32),

            // Biometrika icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF4A90D9),
                  width: 3,
                ),
              ),
              child: const Icon(
                Icons.fingerprint,
                size: 60,
                color: Color(0xFF4A90D9),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Biometrik autentifikatsiya',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Iltioms, shaxsingizni tasdiqlash uchun barmoq\nizidan yoki Face ID dan foydalaning.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 32),

            const Text(
              'Yoki kodni kiriting',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 16),

            // Kod doiralari
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                final isFilled = index < enteredCode.length;
                final isActive = index == enteredCode.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: isFilled
                        ? const Color(0xFFE85C1C)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isActive
                          ? const Color(0xFFE85C1C)
                          : isFilled
                              ? const Color(0xFFE85C1C)
                              : Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  child: isFilled
                      ? const Icon(Icons.circle,
                          color: Colors.white, size: 12)
                      : null,
                );
              }),
            ),

            const SizedBox(height: 16),

            // Qayta yuborish
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Kod kelmadimi? ',
                    style: TextStyle(color: Colors.grey)),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    'Qayta yuborish',
                    style: TextStyle(
                      color: Color(0xFFE85C1C),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Text(' (00:54)',
                    style: TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 32),

            // Raqamlar klaviaturasi
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ...['1', '2', '3', '4', '5', '6', '7', '8', '9']
                      .map((n) => _NumberButton(
                            number: n,
                            onTap: () => _onNumberTap(n),
                          )),
                  const SizedBox(),
                  _NumberButton(
                    number: '0',
                    onTap: () => _onNumberTap('0'),
                  ),
                  IconButton(
                    onPressed: _onDelete,
                    icon: const Icon(Icons.backspace_outlined,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberButton extends StatelessWidget {
  final String number;
  final VoidCallback onTap;

  const _NumberButton({required this.number, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Text(
          number,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}