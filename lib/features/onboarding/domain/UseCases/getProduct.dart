//هذا الكلاس يكون بداخله الدوال التي تم انشائها في ال domain repository اي نستدعيها منه

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../Entity/product_entity.dart';
import '../Repositories/product_repository.dart';

class GetProductsUsecase{

  final ProductsRepository repo;//كائن من ال domain repository من اجل الوصول للدوال التي بداخله


  GetProductsUsecase(this.repo);


  Future<Either<Failure,List<ProductEntity>>> call()async{//دالة موجودة في اي كلاس لكنها من غير تنفيذ تجي افتراضا

    return await repo.getAllProducts();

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