import 'package:flutter/material.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;


    return Scaffold(
      backgroundColor: Colors.white,
      body:SingleChildScrollView(

        child:
              Stack(
                 clipBehavior:Clip.none,//لتجاوز حد ال stack
                 children: [



                   //الشكل السماوي
                   Positioned(
                     top: -80,
                     left: -40,
                     child: Image.asset(

                       'images/bubble06.png', // الصورة السماوية (الأفتح)
                       width: screenWidth * 0.7, // تحكم في الحجم بناءً على عرض الشاشة
                       fit: BoxFit.cover,
                     ),
                   ),


                   //الشكل الأزرق
                   Positioned(
                     top: -200,
                     right: -90,
                     child: Image.asset(

                       'images/bubble07.png', // الصورة السماوية (الأفتح)
                       width: screenWidth * 0.7, // تحكم في الحجم بناءً على عرض الشاشة
                       //fit: BoxFit.cover,
                     ),
                   ),



                   Padding(
                     padding: const EdgeInsets.all(17),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,


                       children: [


                         const SizedBox(height: 120),



                         Text("Create\nAccount",style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              )),













                         Container(
                           margin: EdgeInsets.only(left: 20),
                           child: CustomPaint(
                             painter: DashedCirclePainter(),
                             child: Container(
                               width: 80,
                               height: 80,
                               alignment: Alignment.center,
                               child: IconButton(
                                 icon: const Icon(Icons.camera_alt_outlined, color: Color(0xFF2256F2), size: 32),
                                 onPressed: () {},
                               ),
                             ),
                           ),
                         ),

                         const SizedBox(height: 32),

                         // حقل البريد الإلكتروني
                         TextField(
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


                         const SizedBox(height: 10),


                         // حقل كلمة المرور
                         TextField(
                           obscureText: true,
                           decoration: InputDecoration(
                             hintText: 'Password',
                             filled: true,
                             fillColor: const Color(0xFFF5F6FA),
                             border: OutlineInputBorder(
                               borderRadius: BorderRadius.circular(14),
                               borderSide: BorderSide.none,
                             ),
                             contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                             suffixIcon: const Icon(Icons.visibility_off_outlined, color: Colors.grey),
                           ),
                         ),

                         const SizedBox(height: 10),

                         // حقل رقم الهاتف مع اختيار الدولة
                         Row(
                           children: [
                             Container(
                               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                               decoration: BoxDecoration(
                                 color: const Color(0xFFF5F6FA),
                                 borderRadius: BorderRadius.circular(10),
                               ),
                               child: Row(
                                 children: [
                                   Icon(Icons.countertops),
                                   // Image.network(
                                   //   'https://flagcdn.com/gb.svg',
                                   //   width: 24,
                                   //   height: 18,
                                   // ),
                                   const SizedBox(width: 4),
                                   const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                                 ],
                               ),
                             ),
                             const SizedBox(width: 8),
                             Expanded(
                               child: TextField(
                                 keyboardType: TextInputType.phone,
                                 decoration: InputDecoration(
                                   hintText: 'Your number',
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
                           ],
                         ),

                         const SizedBox(height: 32),
                         // زر Done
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
                               'Done',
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









                 ],




            ),

        //const SizedBox(height: 32),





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