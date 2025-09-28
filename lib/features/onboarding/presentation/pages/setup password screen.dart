import 'package:flutter/material.dart';

import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomTextForm.dart';

class SetupNewPasswordPage extends StatelessWidget {
  const SetupNewPasswordPage({Key? key}) : super(key: key);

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
                      'Setup New Password',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Please, setup a new password for your account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // حقل كلمة المرور الجديدة
                    CustomTextFormWidget(text:"New Password",),
                    const SizedBox(height: 16),
                    // حقل تأكيد كلمة المرور
                    CustomTextFormWidget(text:"Repeat Password",),

                    const SizedBox(height: 120),
                    // زر Save
                    SizedBox(
                      width: double.infinity,
                      child: CustomElevatedButtonWidget(

                        backgroundColor: Color(0xFF2256F2),
                        Textcolor: Colors.white,
                        height: 50
                        ,
                        ontap: (){},
                        text:"Save",)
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
