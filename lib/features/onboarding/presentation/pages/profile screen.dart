import 'package:flutter/material.dart';

import '../widgets/CustomNextButton.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _BottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                // الشريط العلوي
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2256F2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'My Activity',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),

                    Container(
                      height: 40,
                      width: 40,

                      decoration: BoxDecoration(
                          color:Colors.grey[100],
                          borderRadius: BorderRadius.circular(30)

                      ),



                      child: IconButton(
                        icon: const Icon(Icons.grid_view_rounded, color: Color(0xFF2256F2)),
                        onPressed: () {},
                      ),
                    ),

                    VerticalDivider(width:5,),

                    Container(
                      height: 40,
                      width: 40,

                      decoration: BoxDecoration(
                          color:Colors.grey[100],
                          borderRadius: BorderRadius.circular(30)

                      ),
                      child: IconButton(
                        icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF2256F2)),
                        onPressed: () {},
                      ),
                    ),


                    VerticalDivider(width:5,),

                    Container(
                      height: 40,
                      width: 40,

                      decoration: BoxDecoration(
                        color:Colors.grey[100],
                        borderRadius: BorderRadius.circular(30)

                      ),
                      child: IconButton(
                        icon: const Icon(Icons.settings_outlined, color: Color(0xFF2256F2)),
                        onPressed: () {},
                      ),
                    ),

                  ],
                ),
                const SizedBox(height: 24),
                // الترحيب بأسم اليوزر
                const Text(
                  'Hello, Romina!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                Container(
                  padding: EdgeInsets.all(10),
                  decoration:BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10)



                  ),
                  child: Column(children: [


                    // Announcement

                       Row(
                        children: [
                          const Icon(Icons.campaign_rounded, color: Color(0xFF2256F2), size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Announcement',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.black45),
                        ],
                      ),

                    const SizedBox(height: 4),
                    const Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas hendrerit lacus id vulputate.',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                      ),
                    ),







                  ],),
                ),



                const SizedBox(height: 24),
                // Recently viewed
                const Text(
                  'Recently viewed',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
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
                // My Orders
                const Text(
                  'My Orders',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _OrderChip(label: 'To Pay', color: Color(0xFF2256F2)),
                    const SizedBox(width: 8),
                    _OrderChip(label: 'To Receive', color: Color(0xFF2ECC71)),
                    const SizedBox(width: 8),
                    _OrderChip(label: 'To Review', color: Color(0xFFFFC107)),
                  ],
                ),
                const SizedBox(height: 24),
                // Stories
                const Text(
                  'Stories',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) => Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=600',
                            width: 80,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ),
                        if (index == 0)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Live',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                      ],

                    ),




                  ),
                ),

                const SizedBox(height: 24),


                // Stories
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'New Items',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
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
                        Customnextbutton(ontap: (){},icon:Icons.arrow_forward_outlined,)


                      ],
                    ),



                  ],
                ),
                const SizedBox(height: 10),

                SizedBox(
                  height: 165,

                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) => Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            'https://images.pexels.com/photos/1139743/pexels-photo-1139743.jpeg?auto=compress&w=600',
                            width: 140,
                            height: 300,
                            fit: BoxFit.cover,
                          ),
                        ),
                        if (index == 0)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Live',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                      ],

                    ),




                  ),
                ),



              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderChip extends StatelessWidget {
  final String label;
  final Color color;
  const _OrderChip({required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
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
      currentIndex: 3,
      onTap: (_) {},
    );
  }
}