part of 'products_bloc.dart';


//ايضا تكون هذه الكلاسات فارغة تماما
/*
sealed
هي مقاربه لل abstract وبالتالي نستخدمها لكي لايستطيع اي كلاس الوراثه منها غير الكلاسات
التي بنفس الصفحه
وطالما معانا كلاس فقط مهمته التوريث فقط بنكتبها بجانبه
 */

sealed class ProductsEvent extends Equatable {
  const ProductsEvent();


  @override
  // TODO: implement props
  List<Object?> get props =>[];
}


class GetAllProductsEvent extends  ProductsEvent{

}


class RefreshProductsEvent extends  ProductsEvent{

}