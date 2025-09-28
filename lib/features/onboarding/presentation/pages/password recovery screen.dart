import 'package:flutter/material.dart';

class PasswordRecoveryMethodPage extends StatefulWidget {
  const PasswordRecoveryMethodPage({Key? key}) : super(key: key);

  @override
  State<PasswordRecoveryMethodPage> createState() => _PasswordRecoveryMethodPageState();
}

class _PasswordRecoveryMethodPageState extends State<PasswordRecoveryMethodPage> {
  int selectedMethod = 0; // 0: SMS, 1: Email

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // الدائرة الزرقاء الكبيرة في الأعلى يمين
            Positioned(
              top: -120,
              right: -80,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  color: const Color(0xFF2256F2),
                  borderRadius: BorderRadius.circular(140),
                ),
              ),
            ),
            // دائرة زرقاء فاتحة في الأعلى يسار
            Positioned(
              top: 0,
              left: -40,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF2FF),
                  borderRadius: BorderRadius.circular(60),
                ),
              ),
            ),
            // محتوى الصفحة
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 48),
                    // صورة شخصية دائرية
                    Center(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 36,
                          backgroundImage: NetworkImage(
                            'https://randomuser.me/api/portraits/women/44.jpg',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Password Recovery',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'How you would like to restore your password?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // زر SMS
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedMethod = 0;
                        });
                      },
                      child: Container(
                        width: 300,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: selectedMethod == 0 ? const Color(0xFFEAF0FF) : const Color(0xFFF8F6F7),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selectedMethod == 0 ? const Color(0xFF2256F2) : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'SMS',
                              style: TextStyle(
                                color: selectedMethod == 0 ? const Color(0xFF2256F2) : Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            if (selectedMethod == 0)
                              const Padding(
                                padding: EdgeInsets.only(left: 8.0),
                                child: Icon(Icons.check_circle, color: Color(0xFF2256F2), size: 20),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // زر Email
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedMethod = 1;
                        });
                      },
                      child: Container(
                        width: 300,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: selectedMethod == 1 ? const Color(0xFFFDEEEE) : const Color(0xFFF8F6F7),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selectedMethod == 1 ? const Color(0xFFFF3B30) : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Email',
                              style: TextStyle(
                                color: selectedMethod == 1 ? const Color(0xFFFF3B30) : Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            if (selectedMethod == 1)
                              const Padding(
                                padding: EdgeInsets.only(left: 8.0),
                                child: Icon(Icons.check_circle, color: Color(0xFFFF3B30), size: 20),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    const SizedBox(height: 120),



                    // زر Next
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2256F2),
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(fontSize: 18,color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // زر Cancel
                    Center(
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}