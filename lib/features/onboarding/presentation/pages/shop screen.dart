import 'package:flutter/material.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _BottomNavBar(),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 24),
            // شريط علوي
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  const Text(
                    'Shop',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),



                  //const Spacer(),

                  // TextFormField(
                  //   onTap: (){},
                  //
                  //   decoration: InputDecoration(
                  //     hintText:"Search",
                  //     filled: true,
                  //     fillColor:Colors.blue,
                  //     enabledBorder:OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //       borderSide: BorderSide.none
                  //
                  //
                  //     ),
                  //
                  //
                  //
                  //   ),
                  //
                  //
                  // ),
                  //
                  // IconButton(
                  //   icon: const Icon(Icons.search, color: Colors.black54),
                  //   onPressed: () {},
                  // ),
                  // IconButton(
                  //   icon: const Icon(Icons.tune, color: Colors.black54),
                  //   onPressed: () {},
                  // ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // كارد Big Sale مع المؤشرات
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(

                      color: const Color(0xFFFFF6E5),
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.pexels.com/photos/1036623/pexels-photo-1036623.jpeg?auto=compress&w=400'),
                        fit: BoxFit.cover,
                        alignment: Alignment.centerRight,
                        opacity: 0.2,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 20,
                          top: 24,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Big Sale',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE67E22),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Up to 15%',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Happening Now',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // مؤشرات (Dots)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      _Dot(isActive: true),
                      _Dot(isActive: false),
                      _Dot(isActive: false),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Row(
                    //mainAxisAlignment: MainAxisAlignment.spaceAround,


                    children: [
                      const Text(
                        'See all',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),

                      VerticalDivider(width:5,),
                      InkWell(
                        onTap: (){},
                        child: CircleAvatar(

                          radius: 16,
                          backgroundColor: Color(0xFF2256F2),
                          child: Icon(

                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),


                    ],
                  ),

                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  //childAspectRatio: 1.1,
                ),
                itemCount: _categories.length,
                itemBuilder: (context, index) => _CategoryGridCard(category: _categories[index]),
              ),
            ),
            const SizedBox(height: 24),
            // //
            //const SizedBox(height: 32),
          ],
        ),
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
      width: isActive ? 16 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2256F2) : const Color(0xFFE0E6F7),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

const List<Map<String, dynamic>> _categories = [
  {
    'title': 'Clothing',
    'count': 109,
    'images': [
      'https://images.pexels.com/photos/2983464/pexels-photo-2983464.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=100',
    ],
  },
  {
    'title': 'Shoes',
    'count': 30,
    'images': [
      'https://images.pexels.com/photos/298863/pexels-photo-298863.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/2529149/pexels-photo-2529149.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/2529150/pexels-photo-2529150.jpeg?auto=compress&w=100',
    ],
  },
  {
    'title': 'Bags',
    'count': 87,
    'images': [
      'https://images.pexels.com/photos/2983466/pexels-photo-2983466.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139746/pexels-photo-1139746.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139747/pexels-photo-1139747.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139748/pexels-photo-1139748.jpeg?auto=compress&w=100',
    ],
  },
  {
    'title': 'Lingerie',
    'count': 24,
    'images': [
      'https://images.pexels.com/photos/2983467/pexels-photo-2983467.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139749/pexels-photo-1139749.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139750/pexels-photo-1139750.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139751/pexels-photo-1139751.jpeg?auto=compress&w=100',
    ],
  },

  {
    'title': 'Watches',
    'count': 24,
    'images': [
      'https://images.pexels.com/photos/2983467/pexels-photo-2983467.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139749/pexels-photo-1139749.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139750/pexels-photo-1139750.jpeg?auto=compress&w=100',
      'https://images.pexels.com/photos/1139751/pexels-photo-1139751.jpeg?auto=compress&w=100',
    ],
  },

];

class _CategoryGridCard extends StatelessWidget {
  final Map<String, dynamic> category;
  const _CategoryGridCard({required this.category});
  @override
  Widget build(BuildContext context) {
    return Container(




      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          // شبكة صور 2x2
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,//عدد الصور في الصف الواحد
              mainAxisSpacing: 4,//المسافه الافقيه
              crossAxisSpacing: 4,//العموديه
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(4, (i) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(category['images'][i], fit: BoxFit.cover),
              )),
            ),
          ),
         // const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                category['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                '${category['count']} items',
                style: const TextStyle(color: Colors.black45, fontSize: 14),
              ),

            ],
          )


        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  const _ProductCard({required this.index});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {'title': 'Dress', 'img': 'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=200', 'price': 32.0, 'count': 12},
      {'title': 'Sneakers', 'img': 'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&w=200', 'price': 54.0, 'count': 8},
      {'title': 'Bag', 'img': 'https://images.pexels.com/photos/2983466/pexels-photo-2983466.jpeg?auto=compress&w=200', 'price': 21.0, 'count': 5},
      {'title': 'Watch', 'img': 'https://images.pexels.com/photos/190819/pexels-photo-190819.jpeg?auto=compress&w=200', 'price': 99.0, 'count': 3},
      {'title': 'Lingerie', 'img': 'https://images.pexels.com/photos/2983467/pexels-photo-2983467.jpeg?auto=compress&w=200', 'price': 18.0, 'count': 7},
      {'title': 'Accessory', 'img': 'https://images.pexels.com/photos/2983468/pexels-photo-2983468.jpeg?auto=compress&w=200', 'price': 12.0, 'count': 10},
    ];
    final prod = products[index % products.length];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(prod['img'], height: 110, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prod['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${prod['price']}',
                  style: const TextStyle(fontSize: 14, color: Color(0xFF2256F2)),
                ),
                const SizedBox(height: 4),
                Text(
                  '${prod['count']} items',
                  style: const TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
      currentIndex: 1,
      onTap: (_) {},
    );
  }
}