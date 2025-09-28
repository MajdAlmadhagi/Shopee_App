import 'package:flutter/material.dart';

class PasswordTypingPage extends StatefulWidget {
  const PasswordTypingPage({Key? key}) : super(key: key);

  @override
  State<PasswordTypingPage> createState() => _PasswordTypingPageState();
}

class _PasswordTypingPageState extends State<PasswordTypingPage> {
  final TextEditingController _controller = TextEditingController();
  static const int passwordLength = 6;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
                    const SizedBox(height: 56),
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
                      'Hello, Romina!!',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Type your password',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // دوائر كلمة المرور
                    GestureDetector(
                      onTap: () {
                        FocusScope.of(context).requestFocus(FocusNode());
                        FocusScope.of(context).requestFocus(_focusNode);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(passwordLength, (index) {
                          bool filled = index < _controller.text.length;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: filled ? const Color(0xFF2256F2) : const Color(0xFFE0E6F7),
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),
                    ),
                    // حقل الإدخال الفعلي (مخفي)
                    SizedBox(
                      height: 0,
                      width: 0,
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number,
                        maxLength: passwordLength,
                        obscureText: false,
                        enableSuggestions: false,
                        autocorrect: false,
                        autofocus: true,
                        style: const TextStyle(color: Colors.transparent),
                        cursorColor: Colors.transparent,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          counterText: '',
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (_) {
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final FocusNode _focusNode = FocusNode();
}