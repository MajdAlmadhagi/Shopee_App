import 'package:flutter/material.dart';

import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomSmallContainer.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(


        child:  ListView(//اذا البيانات حقيقية نرجعها ل ListView.builder
          padding: const EdgeInsets.all(20),
          children: [


            // الشريط العلوي
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
                ),
                const SizedBox(width: 12),


                  Text(
                    'History',
                    style: const TextStyle( fontSize: 21,fontWeight:FontWeight.bold),
                  ),

                const Spacer(),

                Container(
                  height: 50,
                  width: 50,

                  decoration: BoxDecoration(
                      color:Colors.grey[100],
                      borderRadius: BorderRadius.circular(30)

                  ),



                  child: IconButton(
                    icon: const Icon(Icons.filter_center_focus_rounded, color: Color(0xFF2256F2)),
                    onPressed: () {},
                  ),
                ),

                VerticalDivider(width:5,),

                Container(
                  height: 50,
                  width: 50,

                  decoration: BoxDecoration(
                      color:Colors.grey[100],
                      borderRadius: BorderRadius.circular(30)

                  ),
                  child: IconButton(
                    icon: const Icon(Icons.filter_list_sharp, color: Color(0xFF2256F2)),
                    onPressed: () {},
                  ),
                ),


                VerticalDivider(width:5,),

                Container(
                  height: 50,
                  width: 50,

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
            // قائمة تتبع الطلب
            Container(   //نعمل شرط يشوف اذا في عناصر او لا ونخلي شنطة الفاضي
              height: 150,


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
                      'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=200',

                      width: 145,
                      height: 150,
                      fit: BoxFit.cover,


                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [


                            Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis, //تظهر ال ...
                              'Lorem ipsum dolor sit amet consectetur.',//وصف الطلب,
                              style: const TextStyle( fontSize: 16,fontWeight:FontWeight.bold),
                            ),

                            //Spacer(),





                        Text(
                          'Order #92287157',//رقم الطلب
                          style: const TextStyle( fontSize: 16),
                        ),




                        const SizedBox(height: 17),

                        Row(
                          children: [



                            // Text(
                            //   'Packed',
                            //   style: const TextStyle(fontSize: 20, color: Colors.black87, fontWeight: FontWeight.bold),
                            // ),

                            CustomSmallContainer(

                              height:38 ,
                                width: 70,

                                backgroundColor: Colors.grey[100],
                                text: "April,06"),


                            Spacer(),

                            CustomElevatedButtonWidget(
                              width: 70,
                              height: 38,
                              //backgroundColor: Color(0xFF2256F2),
                              Textcolor: Color(0xFF2256F2),


                              text:"Review",ontap: (){



                              showModalBottomSheet(
                                //backgroundColor: Colors.transparent, // لجعل خلفية الـ BottomSheet نفسه شفافة إذا أردت

                                barrierColor: Colors.white.withOpacity(0.9), // <--- هنا تتحكم بالشفافية

                                //useSafeArea: true,

                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                                ),
                                isScrollControlled: true, // إذا أردت أن يكون الـ BottomSheet قابل للتمدد
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Container(

                                      width: 500, //
                                      decoration: BoxDecoration(

                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(24),
                                      ),



                                      child: Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,//تأخذ اقل حجم او ارتفاع مبدئيا حسب العناصر الي بداخله
                                        children: [
                                          // هنا تضع محتوى الـ BottomSheet مثل قائمة الفواتشرز أو أي عناصر أخرى
                                          Text(
                                            'Review',

                                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                          ),

                                          const SizedBox(height: 30,),



                                          Row(
                                            // crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CircleAvatar(
                                                radius: 28,
                                                backgroundImage: NetworkImage("https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=200"),
                                              ),
                                              const SizedBox(width: 16),


                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Loren ipsum dolor sit amet",
                                                    style: const TextStyle(
                                                      //fontWeight: FontWeight.bod,
                                                      fontSize: 16,
                                                    ),
                                                  ),


                                                  Text(
                                                    "\$1700",
                                                    style:  TextStyle(
                                                      fontWeight:FontWeight.bold,
                                                      fontSize: 16,
                                                    ),
                                                  ),


                                                ],
                                              ),

                                            ],
                                          ),




                                          const SizedBox(height: 10,),



                                          Row(children: [

                                            IconButton(onPressed: (){}, icon: Icon(Icons.star_outline_rounded,size: 50,color: Colors.yellow[700],),),
                                            IconButton(onPressed: (){}, icon: Icon(Icons.star_outline_rounded,size: 50,color: Colors.yellow[700])),
                                            IconButton(onPressed: (){}, icon: Icon(Icons.star_outline_rounded,size: 50,color: Colors.yellow[700])),
                                            IconButton(onPressed: (){}, icon: Icon(Icons.star_outline_rounded,size: 50,color: Colors.yellow[700])),
                                            IconButton(onPressed: (){}, icon: Icon(Icons.star_outline_rounded,size: 50,color: Colors.yellow[700]))


                                          ],),





                                          TextFormField(
                                            maxLines: 4,


                                            decoration: InputDecoration(

                                              alignLabelWithHint:true,//لجعل الوصف في البداية بدلا من الوسط عند تفعيل الmaxLines

                                              filled: true,
                                               fillColor: Color(0xFFEAF0FF),
                                              labelText: 'Your Comment',
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),

                                          //Image.asset("images/Subtraction.png"),

                                          const SizedBox(height: 10,),
                                          Center(
                                            child: CustomElevatedButtonWidget(

                                              width: 350,
                                                height: 45,
                                                backgroundColor: Color(0xFF2256F2),
                                                Textcolor: Colors.white,
                                                text: "Say it!", ontap:(){



                                              showReviewDoneDialog(context);






                                            }),
                                          )



                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );


                            },


                            )

                          ],
                        )


                      ],
                    ),
                  ),

                ],
              ),
            ),


          ],
        ),

      ),
      bottomNavigationBar: _bottomNavBar(),
    );


    /////














  }

  Widget _bottomNavBar() => BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
    ],
    currentIndex: 3,
    onTap: (_) {},
  );
}




void showReviewDoneDialog(BuildContext context) {
  showDialog(
    context: context,

    barrierDismissible: true,
    barrierColor: Colors.white.withOpacity(0.7), // <--- هنا تتحكم بالشفافية
    builder: (context) {
      return Center(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // الكارد الأبيض
            Container(
              margin: const EdgeInsets.only(top: 40),
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'Done!',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22,color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Thank you for your review',
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                          (index) => const Icon(Icons.star, color: Color(0xFFFFB800), size: 37),
                    ),
                  ),
                ],
              ),
            ),
            // الدائرة الزرقاء مع علامة الصح
            CircleAvatar(
              radius: 36,

              backgroundColor: Colors.grey[350],
              child: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(Icons.check_circle_rounded, color: Colors.blue, size: 30),
              ),
            ),
          ],
        ),
      );
    },
  );
}


