import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';//مكتبه خاصه بسلايدر المتحرك للصور


class HelloCardPage extends StatelessWidget {
  const HelloCardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // الدائرة الزرقاء الكبيرة بالخلف
          Positioned(
            top: -120,
            //left:,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                color: const Color(0xFF2256F2),
                borderRadius: BorderRadius.circular(140),
              ),
            ),
          ),
          // محتوى الكارد
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  // الكارد الأبيض
                  Container(
                    width: 300,
                    height: 500,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 16,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // صورة في الأعلى
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                          child: CarouselSlider(
                              options: CarouselOptions(
                                height: 260, //ارتفاع السلايدر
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
                              items: [

                                Image.network(
                                  'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=600',
                                  height: 250,
                                  width: double.infinity,

                                  fit: BoxFit.cover,
                                )

                              ]


                          )
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Hello',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.0),
                          child: Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non consectetur turpis. Morbi eu eleifend lacus.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // مؤشرات أسفل الكارد
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _Dot(isActive: false),
                      _Dot(isActive: false),
                      _Dot(isActive: true),
                      _Dot(isActive: false),

                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool isActive;
  const _Dot({required this.isActive});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      //width: isActive ? 16 : 15,
      width: 15,

      height: 15,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2256F2) : const Color(0xFFE0E6F7),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}