

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
class CustomCursorSlider extends StatelessWidget {
  final List<Widget> itemsList; // تسميتها "itemsList" لتجنب التضارب مع "items" في CarouselSlider

  final double? height;

  const CustomCursorSlider({super.key,required this.itemsList, this.height});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
        options: CarouselOptions(
          height: height, //ارتفاع السلايدر
          // يحدد جزء الشاشة الذي يجب أن تشغله كل صوره اي نسبة ظهورها لحالها كم.

          // enlargeCenterPage: true,
          autoPlay: true, //لتفعيل التنقل التلقائي
          viewportFraction: 0.99,
          // //يحدد المدة بين الصور التلقائي.
          autoPlayAnimationDuration:
          const Duration(milliseconds: 500),
          // height: 250,
          // // enlargeCenterPage: true,
          // autoPlay: true,
          // aspectRatio: 16 / 9,
          // enableInfiniteScroll: true,
        ),
        items: itemsList.map((item) {
          // يمكن هنا إضافة أي تنسيق إضافي لكل عنصر إذا لزم الأمر،
          // ولكن بشكل عام، إذا كانت itemsList تحتوي بالفعل على Widgets،
          // فيمكن تمريرها مباشرة.
          // بما أنك تريد Images، يمكن أن يكون هذا ببساطة:
          return Builder(
            builder: (BuildContext context) {
              return Container(
                // يمكنك إضافة padding أو margin هنا إذا كنت تريد مسافة بين الصور
                child: item, // استخدام الويدجت (الصورة) التي تم تمريرها
              );
            },
          );
        }).toList(), // تحويل الـ Iterable إلى List





    );
  }
}
