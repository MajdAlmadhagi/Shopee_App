//قي هذا المجلد نعرف الخدمات التي تقدمها ال feature المعينة وعندنا الان هي products

import 'package:dartz/dartz.dart';
import 'package:tasks/features/onboarding/domain/Entity/product_entity.dart';

import '../../../../core/errors/failures.dart';



abstract class ProductsRepository{//كلاس تجريدي يعرف فقط الدوال و يتم تنفيذ هذه الدوال او خدماته في طبقة ال data

  Future<Either<Failure,List<ProductEntity>>> getAllProducts();
  Future<Either<Failure,Unit>> addProducts(ProductEntity product);
  Future<Either<Failure,Unit>> deleteProducts(int id);









}