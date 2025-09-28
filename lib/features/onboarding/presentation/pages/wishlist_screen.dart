import 'package:flutter/material.dart';

import '../widgets/CustomNextButton.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //bottomNavigationBar: _BottomNavBar(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Wishlist', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),

        //textAlign: TextAlign.end ,

      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Recently viewed
          // const Text(
          //   'Recently viewed',
          //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          // ),
          // const SizedBox(height: 12),
          // SizedBox(
          //   height: 56,
          //   child: ListView.separated(
          //     scrollDirection: Axis.horizontal,
          //     itemCount: _recentlyViewed.length,
          //     separatorBuilder: (_, __) => const SizedBox(width: 12),
          //     itemBuilder: (context, index) => CircleAvatar(
          //       radius: 28,
          //       backgroundImage: NetworkImage(_recentlyViewed[index]),
          //     ),
          //   ),
          // ),


         // Customrecentview()

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [



            const Text(
              'Recently viewed',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),


            Customnextbutton(ontap: (){},icon:Icons.arrow_forward_outlined,)

          ],),

          const SizedBox(height: 12),
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 6,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(
                  'https://randomuser.me/api/portraits/women/${40 + index}.jpg',
                ),
              ),
            ),
          ),







          const SizedBox(height: 24),
          // قائمة المنتجات المفضلة
          ..._wishlist.map((item) => Container(   //نعمل شرط يشوف اذا في عناصر او لا ونخلي القلب الفاضي
            height: 140,


            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    item['img'],
                    width: 100,
                    height: 135,
                    fit: BoxFit.cover,


                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        style: const TextStyle( fontSize: 16),
                      ),
                      const SizedBox(height: 20),

                          Text(
                            '\$${item['price']}',
                            style: const TextStyle(fontSize: 18, color: Colors.black87, fontWeight: FontWeight.bold),
                          ),


                      const SizedBox(height: 10),

                      Row(
                       // mainAxisAlignment:MainAxisAlignment.spaceEvenly,
                        children: [

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Pink',//قادمه من ال api فيما بعد
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),




                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'M',//قادمه من ال api فيما بعد
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Spacer(),//للتباعد

                          
                          InkWell(
                              onTap: (){},

                              child: Image.asset("images/Addwish.png"))
                          // IconButton(
                          //   icon: const Icon(Icons.plus, color: Color(0xFF2256F2)),
                          //   onPressed: () {},
                          // ),


                        ],
                      )


                    ],
                  ),
                ),
                // زر حذف
                // IconButton(
                //   icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                //   onPressed: () {},
                // ),
                // زر إضافة إلى السلة

              ],
            ),
          )),
        ],
      ),
    );
  }
}

const List<String> _recentlyViewed = [
  'https://randomuser.me/api/portraits/women/44.jpg',
  'https://randomuser.me/api/portraits/women/45.jpg',
  'https://randomuser.me/api/portraits/women/46.jpg',
  'https://randomuser.me/api/portraits/women/47.jpg',
  'https://randomuser.me/api/portraits/women/48.jpg',
];

const List<Map<String, dynamic>> _wishlist = [
  {
    'img': 'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=200',
    'title': 'Pink Dress',
    'price': 7.00,
    'oldPrice': 12.00,
  },
  {
    'img': 'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=200',
    'title': 'Red Dress',
    'price': 9.00,
    'oldPrice': null,
  },
  {
    'img': 'https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200',
    'title': 'Yellow Dress',
    'price': 5.90,
    'oldPrice': 9.00,
  },
];

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF2256F2),
      unselectedItemColor: Colors.black38,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border_rounded),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: '',
        ),
      ],
      currentIndex: 2,
      onTap: (_) {},
    );
  }
}