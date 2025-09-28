
//كلاس تحويل البيانات القادمه او الجايه من والى ال api ..من جسون الى دارت والعكس
//ايضا هو الذي تأتيه القيم من Entity وايضا يمرر القيم الى ال Entity لانه يستخدم خصائصه ويشير اليه بالسوبر

import 'package:tasks/features/Card/domain/Entity/cart_entity.dart';

class CartItemsModel extends CartEntity{

  CartItemsModel({required super.id, required super.title, required super.description, required super.price, required super.image, required super.quantity});//:super تشير الى الكلاس الاب على ان هذه دالة البناء هي نفسها والقيم التي سوف تتخزن هنا ايضا ستكون في الاب؟؟



// CartItemsModel.fromJson >>named Constructor
  factory CartItemsModel.fromJson(Map<String,dynamic>json){//دالة بناء ذات اسم للتحويل من json الى dart

    return CartItemsModel(//ترجع كائن  قيمه تاتي من json
        id: json['id'],
        title:json['title'],
        description:json['description'],
        price:json['price'].toDouble(),//لتجنب حدوث خطأ من خلال تحويلها في حال تم استقبال قيمة من نوع int واحنا معرفين بداخل الكلاس الاب ان القيمه من نوع double فقط
        image:json['image'],
      quantity: json['quantity'],


    );


  }

  Map<String,dynamic> toJson(){

    return {
      'id':id,
      'title':title,
      'description':description,
      'price':price,
      'image':image


    };

    //'id','title',...     هذه هي اسماء المفاتيح التي في الjson api نفسه
    //انما القيم تأتي من ال ProductEntity اولا ثم تمر للCartItemsModel لانه وارث له والعكس عند الارسال للProductEntity الذي ينقل للui

  }



}