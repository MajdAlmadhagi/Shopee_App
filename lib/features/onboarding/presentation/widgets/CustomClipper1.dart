import 'package:flutter/material.dart';


// CustomClipper للشكل الأزرق العلوي
class TopCurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();

    // ابدأ من الزاوية العلوية اليسرى
    path.lineTo(0, size.height * 0.7); // انزل قليلاً لأسفل على اليسار

    // ارسم المنحنى السفلي للشكل الأزرق
    var firstControlPoint = Offset(size.width * 0.25, size.height);
    var firstEndPoint = Offset(size.width * 0.5, size.height * 0.8);
    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy, firstEndPoint.dx, firstEndPoint.dy);

    var secondControlPoint = Offset(size.width * 0.75, size.height * 0.6);
    var secondEndPoint = Offset(size.width, size.height * 0.9);
    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy, secondEndPoint.dx, secondEndPoint.dy);

    // أكمل إلى الزاوية العلوية اليمنى
    path.lineTo(size.width, 0);

    // أغلق المسار لإنشاء الشكل الكامل
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false; // لا حاجة لإعادة القص ما لم تتغير خصائص الكليبر
  }
}











