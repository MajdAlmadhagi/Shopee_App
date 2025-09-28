import 'package:flutter/material.dart';

import '../widgets/CustomNavigationBar.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomNavBarWidget(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Reviews', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),

        //textAlign: TextAlign.end ,

        ),
        //centerTitle: true,
       // iconTheme: const IconThemeData(color: Colors.black),




      body: SafeArea(



/*
        //لاينفع عمل ListView باخل Column هذا يسبب خطا في الشاشة لان ال column بطبيعته يعطي الابناء التي بداخله مساحه غير محدوده من الشاشه

وال listview تأخذ بطبيعتها مساحه محدوده وباقي العناصر يتم تمريرها
 */

        //Text('Reviews', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),


      child:


            ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _reviews.length,
              itemBuilder: (context, index) {
                final review = _reviews[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(review['avatar']),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [


                            Text(
                              review['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            _Stars(rating: review['rating']),


                            const SizedBox(height: 8),
                            Text(
                              review['comment'],
                              style: const TextStyle(fontSize: 15, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),










      ),
    );
  }
}

const List<Map<String, dynamic>> _reviews = [
  {
    'avatar': 'https://randomuser.me/api/portraits/women/44.jpg',
    'name': 'Veronica',
    'rating': 5,
    'comment': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam euismod, urna eu tincidunt consectetur, nisi nisl aliquam eros, eget consequat ante justo vitae odio.'
  },
  {
    'avatar': 'https://randomuser.me/api/portraits/men/32.jpg',
    'name': 'Ahmed',
    'rating': 4,
    'comment': 'Great product! Highly recommended. Pellentesque habitant morbi tristique senectus et netus et malesuada.'
  },
  {
    'avatar': 'https://randomuser.me/api/portraits/women/65.jpg',
    'name': 'Emily',
    'rating': 5,
    'comment': 'Very satisfied. Mauris non tempor quam, et lacinia sapien. Mauris accumsan eros eget libero posuere vulputate.'
  },
];

class _Stars extends StatelessWidget {
  final int rating;
  const _Stars({required this.rating});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (i) => Icon(
        Icons.star,
        color: i < rating ? const Color(0xFFFFC107) : Colors.grey[300],
        size: 18,
      )),
    );
  }
}
