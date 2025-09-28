import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    final screenWidth = MediaQuery.of(context).size.width;


    return Scaffold(
        backgroundColor: Colors.white,
        body:SingleChildScrollView(

          child: Stack(
            children: [











              Positioned(
                top: -20,
                left: -38,
                child: Image.asset(

                  'images/bubble03.png', // الصورة السماوية (الأفتح)
                  width: screenWidth * 0.7, // تحكم في الحجم بناءً على عرض الشاشة
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top:0, // أزحها لأسفل قليلاً لتكون أسفل الأولى
                left: 0,
                child: Image.asset(
                  'images/bubble04.png', // الصورة الزرقاء (الأغمق)
                  width: screenWidth * 0.5, // تحكم في الحجم بناءً على عرض الشاشة
                  fit: BoxFit.cover,

                ),
              ),

              Positioned(
                top:80, // أزحها لأسفل قليلاً لتكون أسفل الأولى
                right: -90,
                child: Image.asset(
                  'images/bubblle05.png', // الصورة الزرقاء (الأغمق)
                  width: screenWidth * 0.5, // تحكم في الحجم بناءً على عرض الشاشة
                  fit: BoxFit.none,

                ),
              ),




              Column(

                //mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [


                    //const SizedBox(height: 32),




                    const SizedBox(height: 400),


                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text("Login",style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      )),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text("Good to see you back",style: TextStyle(
                        fontSize: 17,
                       // fontWeight: FontWeight.bold,
                        color: Colors.black,
                      )),
                    ),




                    // حقل البريد الإلكتروني
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Email',
                          filled: true,
                          fillColor: const Color(0xFFF5F6FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                        ),
                      ),
                    ),





                    const SizedBox(height: 32),
                    // زر Done
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {

                            Navigator.of(context).pushNamed("readyCardPage");


                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2256F2),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Done',
                            style: TextStyle(fontSize: 18,color: Colors.white),
                          ),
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



                    //const SizedBox(height: 24),


















                    //       SafeArea(
                    //         child: Stack(
                    //           children: [
                    //             // أشكال الخلفية الزرقاء
                    //             Positioned(
                    //               top: -60,
                    //               right: 300,
                    //               child: Container(
                    //                 width: 180,
                    //                 height: 230,
                    //                 decoration: BoxDecoration(
                    //                   color: const Color(0xFF2256F2),
                    //                   borderRadius: BorderRadius.circular(100),
                    //                 ),
                    //                 child:Stack(
                    //
                    //                   children: [
                    //                     Positioned(
                    //                       top: 80,
                    //                       left: 50,
                    //
                    //                       child: const Text(
                    //                         'Create\nAccount',
                    //                         style: TextStyle(
                    //                           fontSize: 34,
                    //                           fontWeight: FontWeight.bold,
                    //                           color: Colors.black,
                    //                         ),
                    //                       ),
                    //                     ),
                    //
                    //
                    //                   ],
                    //                 ),
                    //               ),
                    //             ),
                    //             Positioned(
                    //               top: 100,
                    //               left: -40,
                    //               child: Container(
                    //                 width: 100,
                    //                 height: 100,
                    //                 decoration: BoxDecoration(
                    //                   color: const Color(0xFFEDF2FF),
                    //                   borderRadius: BorderRadius.circular(60),
                    //                 ),
                    //               ),
                    //             ),
                    //             Positioned(
                    //               top: 60,
                    //               right: 10,
                    //               child: Container(
                    //                 width: 60,
                    //                 height: 60,
                    //                 decoration: BoxDecoration(
                    //                   color: const Color(0xFF2256F2).withOpacity(0.7),
                    //                   borderRadius: BorderRadius.circular(40),
                    //                 ),
                    //               ),
                    //             ),
                    //             // محتوى الصفحة
                    //             SingleChildScrollView(
                    //               child: Padding(
                    //                 padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    //                 child: Column(
                    //                   crossAxisAlignment: CrossAxisAlignment.start,
                    //                   children: [
                    //                     const SizedBox(height: 48),
                    //                     // const Text(
                    //                     //   'Create Account',
                    //                     //   style: TextStyle(
                    //                     //     fontSize: 34,
                    //                     //     fontWeight: FontWeight.bold,
                    //                     //     color: Colors.black,
                    //                     //   ),
                    //                     // ),
                    //                     const SizedBox(height: 32),
                    //                     Center(
                    //                       child: CustomPaint(
                    //                         painter: DashedCirclePainter(),
                    //                         child: Container(
                    //                           width: 80,
                    //                           height: 80,
                    //                           alignment: Alignment.center,
                    //                           child: IconButton(
                    //                             icon: const Icon(Icons.camera_alt_outlined, color: Color(0xFF2256F2), size: 32),
                    //                             onPressed: () {},
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     ),
                    //                     const SizedBox(height: 32),
                    //                     // حقل البريد الإلكتروني
                    //                     TextField(
                    //                       decoration: InputDecoration(
                    //                         hintText: 'Email',
                    //                         filled: true,
                    //                         fillColor: const Color(0xFFF5F6FA),
                    //                         border: OutlineInputBorder(
                    //                           borderRadius: BorderRadius.circular(14),
                    //                           borderSide: BorderSide.none,
                    //                         ),
                    //                         contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                    //                       ),
                    //                     ),
                    //                     const SizedBox(height: 16),
                    //                     // حقل كلمة المرور
                    //                     TextField(
                    //                       obscureText: true,
                    //                       decoration: InputDecoration(
                    //                         hintText: 'Password',
                    //                         filled: true,
                    //                         fillColor: const Color(0xFFF5F6FA),
                    //                         border: OutlineInputBorder(
                    //                           borderRadius: BorderRadius.circular(14),
                    //                           borderSide: BorderSide.none,
                    //                         ),
                    //                         contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                    //                         suffixIcon: const Icon(Icons.visibility_off_outlined, color: Colors.grey),
                    //                       ),
                    //                     ),
                    //                     const SizedBox(height: 16),
                    //                     // حقل رقم الهاتف مع اختيار الدولة
                    //                     Row(
                    //                       children: [
                    //                         Container(
                    //                           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    //                           decoration: BoxDecoration(
                    //                             color: const Color(0xFFF5F6FA),
                    //                             borderRadius: BorderRadius.circular(10),
                    //                           ),
                    //                           child: Row(
                    //                             children: [
                    //                               Icon(Icons.countertops),
                    //                               // Image.network(
                    //                               //   'https://flagcdn.com/gb.svg',
                    //                               //   width: 24,
                    //                               //   height: 18,
                    //                               // ),
                    //                               const SizedBox(width: 4),
                    //                               const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                    //                             ],
                    //                           ),
                    //                         ),
                    //                         const SizedBox(width: 8),
                    //                         Expanded(
                    //                           child: TextField(
                    //                             keyboardType: TextInputType.phone,
                    //                             decoration: InputDecoration(
                    //                               hintText: 'Your number',
                    //                               filled: true,
                    //                               fillColor: const Color(0xFFF5F6FA),
                    //                               border: OutlineInputBorder(
                    //                                 borderRadius: BorderRadius.circular(14),
                    //                                 borderSide: BorderSide.none,
                    //                               ),
                    //                               contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                    //                             ),
                    //                           ),
                    //                         ),
                    //                       ],
                    //                     ),
                    //                     const SizedBox(height: 32),
                    //                     // زر Done
                    //                     SizedBox(
                    //                       width: double.infinity,
                    //                       child: ElevatedButton(
                    //                         onPressed: () {},
                    //                         style: ElevatedButton.styleFrom(
                    //                           backgroundColor: const Color(0xFF2256F2),
                    //                           padding: const EdgeInsets.symmetric(vertical: 18),
                    //                           shape: RoundedRectangleBorder(
                    //                             borderRadius: BorderRadius.circular(10),
                    //                           ),
                    //                         ),
                    //                         child: const Text(
                    //                           'Done',
                    //                           style: TextStyle(fontSize: 18),
                    //                         ),
                    //                       ),
                    //                     ),
                    //                     const SizedBox(height: 16),
                    //                     // زر Cancel
                    //                     Center(
                    //                       child: TextButton(
                    //                         onPressed: () {},
                    //                         child: const Text(
                    //                           'Cancel',
                    //                           style: TextStyle(
                    //                             color: Colors.black54,
                    //                             fontSize: 16,
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     ),
                    //                     const SizedBox(height: 24),
                    //                   ],
                    //                 ),
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     );
                    //   }
                    // }


                  ]
              ),
            ],
          ),
        )

    );


  }

}


//Widget لرسم دائرة متقطعة حول زر الكاميرا
class DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFF2256F2)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    const int dashCount = 24;
    const double gap = 2;
    final double radius = size.width / 2 - 1;
    final double dashLength = 2 * 3.141592653589793 * radius / dashCount - gap;
    for (int i = 0; i < dashCount; i++) {
      final double startAngle = (2 * 3.141592653589793 / dashCount) * i;
      final double endAngle = startAngle + dashLength / radius;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: radius),
        startAngle,
        endAngle - startAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}