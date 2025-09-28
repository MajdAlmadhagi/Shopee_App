import 'package:flutter/material.dart';

class CategoriesFilterPage extends StatefulWidget {
  const CategoriesFilterPage({Key? key}) : super(key: key);

  @override
  State<CategoriesFilterPage> createState() => _CategoriesFilterPageState();
}

class _CategoriesFilterPageState extends State<CategoriesFilterPage> {
  int selectedGender = 0; // 0: All, 1: Female, 2: Male
  String? selectedCategory;
  final Map<String, List<String>> categories = {
    'Clothes': ['T-Shirts', 'Jeans', 'Jackets', 'Suits'],
    'Shoes': ['Sneakers', 'Boots', 'Sandals'],
    'Bags': ['Handbags', 'Backpacks', 'Wallets'],
    'Accessories': ['Watches', 'Belts', 'Hats'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   title: const Text('Categories Filter', style: TextStyle(color: Colors.black)),
      //   centerTitle: true,
      //   iconTheme: const IconThemeData(color: Colors.black),
      // ),
      body: SafeArea(//للابتعاد مسافة من اجزاء الهاتف وعدم التداخل به
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text('All Categories', style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold)),

                  IconButton(onPressed: (){}, icon:Icon(Icons.cancel_outlined)),


                ],
              ),
            ),




            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // أزرار الجنس
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _GenderChip(
                        label: 'All',
                        isActive: selectedGender == 0,
                        onTap: () => setState(() => selectedGender = 0),
                      ),
                      const SizedBox(width: 12),
                      _GenderChip(
                        label: 'Female',
                        isActive: selectedGender == 1,
                        onTap: () => setState(() => selectedGender = 1),
                      ),
                      const SizedBox(width: 12),
                      _GenderChip(
                        label: 'Male',
                        isActive: selectedGender == 2,
                        onTap: () => setState(() => selectedGender = 2),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),



                  // قائمة الفئات
                  const SizedBox(height: 16),
                  ...categories.keys.map((cat) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = selectedCategory == cat ? null : cat;
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          height: 55,
                          //padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(


                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],


                            color:  Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            // border: Border.all(
                            //   //color: selectedCategory == cat ? const Color(0xFF2256F2) : Colors.transparent,
                            //   width: 2,
                            // ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [


                              Row(

                                  children: [


                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network('https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=400',
                                      width: 70,fit:BoxFit.fill,
                                    ),
                                  ),


                                  SizedBox(width:10,),

                                  Text(
                                    cat,
                                    style: TextStyle(
                                      color: selectedCategory == cat ? const Color(0xFF2256F2) : Colors.black87,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),

                                ]),



                              Icon(
                                selectedCategory == cat ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                color: selectedCategory == cat ? const Color(0xFF2256F2) : Colors.black45,
                                size:32,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (selectedCategory == cat)
                      Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),

    child: GridView.count(
    shrinkWrap: true,
    crossAxisCount: 2,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
    childAspectRatio: 3.5,//لتصغير حجم ال grid او تكبيره لانه بالاساس يأخذ مساحه كبيره
    physics: const NeverScrollableScrollPhysics(),
    children: categories[cat]!.map((sub) => Container(
    alignment: Alignment.center,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    decoration: BoxDecoration(
    color:  Colors.white,
    borderRadius: BorderRadius.circular(10),
      border:Border.all(color:Colors.deepOrangeAccent)
    ),
    child: Text(
    sub,
    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
    ),
    )).toList(),
                          ),
                        ),
                      ],
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {//ويدجيت الفلتره حسب الجنس
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  const _GenderChip({required this.label, required this.isActive, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFF5F6FA) : const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(16),
          border:  isActive? Border.all(color:Color(0xFF2256F2)) : null
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Color(0xFF2256F2) : Colors.black54,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
      ),
    );
  }
}