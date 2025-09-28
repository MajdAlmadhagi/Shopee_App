//قي هذا المجلد نعرف الخدمات التي تقدمها ال feature المعينة وعندنا الان هي cartproducts

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../Entity/cart_entity.dart';



abstract class CartsRepository{//كلاس تجريدي يعرف فقط الدوال و يتم تنفيذ هذه الدوال او خدماته في طبقة ال data

  Future<Either<Failure,List<CartEntity>>> getCartItems();
  Future<Either<Failure,Unit>> addToCart(CartEntity product);
  Future<Either<Failure,Unit>> deleteFromCart(String id);









}