import 'package:flutter/material.dart';
import 'features/onboarding/presentation/pages/Home_Screen.dart';
import 'features/onboarding/presentation/pages/Profile_Screen.dart';
import 'features/onboarding/presentation/pages/add_card_screen.dart';
import 'features/onboarding/presentation/pages/cart_screen.dart';
import 'features/onboarding/presentation/pages/categoryFilterScreen.dart';
import 'features/onboarding/presentation/pages/flash screen.dart';
import 'features/onboarding/presentation/pages/hello screen.dart';
import 'features/onboarding/presentation/pages/history_screen.dart';
import 'features/onboarding/presentation/pages/login screen.dart';
import 'features/onboarding/presentation/pages/password recovery code.dart';
import 'features/onboarding/presentation/pages/password recovery screen.dart';
import 'features/onboarding/presentation/pages/password screen.dart';
import 'features/onboarding/presentation/pages/password screen2.dart';
import 'features/onboarding/presentation/pages/paymant_screen.dart';
import 'features/onboarding/presentation/pages/product_details.dart';
import 'features/onboarding/presentation/pages/profile screen.dart';
import 'features/onboarding/presentation/pages/ready screen.dart';
import 'features/onboarding/presentation/pages/reviews screen.dart';
import 'features/onboarding/presentation/pages/setting_screen.dart';
import 'features/onboarding/presentation/pages/setup password screen.dart';
import 'features/onboarding/presentation/pages/shop screen.dart';
import 'features/onboarding/presentation/pages/signup.dart';
import 'features/onboarding/presentation/pages/start screen.dart';
import 'features/onboarding/presentation/pages/to_recieve_progress.dart';
import 'features/onboarding/presentation/pages/to_recieve_screen.dart';
import 'features/onboarding/presentation/pages/wishlist_screen.dart';
import 'home.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: "Raleway"



    ),

    home: StartPage(),

    //home: CreateAccountPage(),
    //home: LoginPage(),
    //home: PasswordPage(),
    //home: PasswordTypingPage(),
      //home:PasswordRecoveryMethodPage(),
    //home:PasswordRecoveryCodePage(),

//home: SetupNewPasswordPage(),
    //home:HelloCardPage(),
    //home:readyCardPage(),
    //home: ProfilePage(),
    //home:ShopPage(),
    //home: FlashSalePage(),
    //home:CategoriesFilterPage(),
    //home:ReviewsPage(),
    //home:WishlistPage(),
        //home:CartPage()
    //home:PaymentPage(),
    //home:SettingsFullPage(),
    //home: SettingsProfilePage(),

    //home: SettingsAddCardPage(),

    //home: ProductDetailsPage(),


    //home: Home(),

    //home: ToReceivePage(),
    //home:ToReceiveProgressPage(),

    //home: HistoryPage(),

    routes: {


      "CreateAccountPage":(context)=>CreateAccountPage(),
      "LoginPage":(context)=>LoginPage(),

      "PasswordPage":(context)=>PasswordPage(),

      "HelloCardPage":(context)=>HelloCardPage(),

      "readyCardPage":(context)=>readyCardPage(),

      "ProfilePage":(context)=>ProfilePage(),
      "ShopPage":(context)=>ShopPage(),
      "FlashSalePage":(context)=>FlashSalePage(),

      "CategoriesFilterPage":(context)=>CategoriesFilterPage(),

      "WishlistPage":(context)=>WishlistPage(),
      "CartPage":(context)=>CartPage(),
      "PaymentPage":(context)=>PaymentPage(),
      "SettingsFullPage":(context)=>SettingsFullPage(),
      "SettingsProfilePage":(context)=>SettingsProfilePage(),
      "SettingsAddCardPage":(context)=>SettingsAddCardPage(),
      "ToReceivePage":(context)=>ToReceivePage(),

      "ToReceiveProgressPage":(context)=>ToReceiveProgressPage(),

      "HistoryPage":(context)=>HistoryPage(),

      "HomePage":(context)=>HomePage(),
      "ProfilePage":(context)=>ProfilePage(),
      "SettingsProfilePage":(context)=>SettingsProfilePage(),


















    },


  ));
}


