import 'package:flutter/material.dart';

import '../widgets/CustomElevatedButton.dart';
import '../widgets/CustomTextForm.dart';

class SettingsProfilePage extends StatelessWidget {
  const SettingsProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold,fontSize:25)),
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   centerTitle: false,
      // ),
      body: SafeArea(


        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold,fontSize:25)),
              const Text('Your Profile', style: TextStyle(fontSize:16)),



              const SizedBox(height: 16),
              Stack(
                clipBehavior: Clip.none,//للسماح بالخروج عن الstack دون الاقتصاص منه
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('images/q.jpg'),
                  ),
                  Positioned(
                    top: 6,
                    right: -13,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Color(0xFF2256F2),
                      child: const Icon(Icons.edit, color: Colors.white, size: 17),
                    ),
                  ),
                ],
              ),

              //النصوص ديناميكيه هنا تكون قادمه من ال api
              const SizedBox(height: 24),
              CustomTextFormWidget(text: "Romina",),
              //const SizedBox(height: 12),
              CustomTextFormWidget(text: "msm@gmail.com",),
              //const SizedBox(height: 12),
              CustomTextFormWidget(text: "*******",),
              Spacer(),//لاخذ المساحه الكامله بين الويدجتس

              Center(
                child: CustomElevatedButtonWidget(

                  width: 335,
                  height: 50,
                  backgroundColor: Color(0xFF2256F2),
                  Textcolor: Colors.white,
                  text: "Save Changes",ontap: (){},),
              ),
            ],
          ),
        ),
      ),
      //bottomNavigationBar: _bottomNavBar(),
    );
  }

  Widget _profileField(String value) => TextFormField(
    initialValue: value,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    ),
    readOnly: true,
  );

  Widget _bottomNavBar() => BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ''),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
    ],
    currentIndex: 4,
    onTap: (_) {},
  );
}