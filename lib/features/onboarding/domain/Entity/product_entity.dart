import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

//هذا هو الكلاس المصغر الذي يستخدمه التطبيق او الواجهات يشكل مباشر

class ProductEntity extends Equatable{

  final int id;
  final String title;
  final String description;
  final double price;
  final String image;

  ProductEntity({

   required this.id,required this.title,required this.description,required this.price,required this.image
  }

  );




  @override
  // TODO: implement props
  List<Object?> get props => [id,title,description,price,image];



}