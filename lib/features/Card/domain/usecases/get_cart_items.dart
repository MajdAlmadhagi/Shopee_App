//هذا الكلاس يكون بداخله الدوال التي تم انشائها في ال domain repository اي نستدعيها منه

import 'package:dartz/dartz.dart';
import 'package:tasks/features/Card/domain/Entity/cart_entity.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/cart_repository.dart';

class GetCartItemsUsecase{

  final CartsRepository repo;//كائن من ال domain repository من اجل الوصول للدوال التي بداخله


  GetCartItemsUsecase(this.repo);


  Future<Either<Failure,List<CartEntity>>> call()async{//دالة موجودة في اي كلاس لكنها من غير تنفيذ تجي افتراضا

    return await repo.getCartItems();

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