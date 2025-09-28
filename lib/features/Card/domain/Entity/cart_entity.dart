import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

//هذا هو الكلاس المصغر الذي يستخدمه التطبيق او الواجهات يشكل مباشر

class CartEntity extends Equatable{

  final String id;
  final String title;
  final String description;
  final double price;
  final String image;
  final int quantity;

  CartEntity({

    required this.id,required this.title,required this.description,required this.price,required this.image,required this.quantity
  }

      );




  @override
  // TODO: implement props
  List<Object?> get props => [id,title,description,price,image,quantity];



}