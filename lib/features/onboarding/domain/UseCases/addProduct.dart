//هذا الكلاس يكون بداخله الدوال التي تم انشائها في ال domain repository اي نستدعيها منه

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../Entity/product_entity.dart';
import '../Repositories/product_repository.dart';

class AddProductsUsecase{

  final ProductsRepository repo;//كائن من ال domain repository من اجل الوصول للدوال التي بداخله


  AddProductsUsecase(this.repo);


  Future<Either<Failure,Unit>> call(ProductEntity product)async{//دالة موجودة في اي كلاس لكنها من غير تنفيذ تجي افتراضا

    return await repo.addProducts(product);

  }


}
/*
call

تجعل الكلاس callable اي بمعنى بمجرد تعريفها بداخل الكلاس
يصبح الكلاس قابل للاستدعاء مثل الدالة ..هكذا

Hello{
call(String name){print name}


}

Hello hello=Hello();
نستدعيه
hello();
او
hello.call();


 */