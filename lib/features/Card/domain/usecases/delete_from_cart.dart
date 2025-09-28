//هذا الكلاس يكون بداخله الدوال التي تم انشائها في ال domain repository اي نستدعيها منه

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/cart_repository.dart';

class DeleteCartItemsUsecase{

  final CartsRepository repo;//كائن من ال domain repository من اجل الوصول للدوال التي بداخله


  DeleteCartItemsUsecase(this.repo);


  Future<Either<Failure,Unit>> call(String productId)async{//دالة موجودة في اي كلاس لكنها من غير تنفيذ تجي افتراضا

    return await repo.deleteFromCart(productId);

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