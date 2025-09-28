import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tasks/core/errors/failures.dart';
import 'package:tasks/features/onboarding/domain/Entity/product_entity.dart';

import '../../../../core/strings/failures.dart';
import '../../domain/UseCases/getProduct.dart';

part 'products_event.dart';
part 'products_state.dart';


//تتكلم مع كلاسات ال usecase اي في هذا الكلاس كل event يتكلم ويصل لل usecase التي تقابله


/*
اولا نقوم بتعريف الbloc تبعنا بداخل الmain  والذي هو هنا  ProductsBloc من خلال
BlocProvider(create:(context =>ProductsBloc),child:MaterialApp)

من ثم نقوم بوضع ال BlocBuilder<ProductsBloc,ProductsState>(builder:(context,state)=>Text("${state.products"))
بداخل الويدجيت المتغير في الصفحه


**من خلال state نصل للمتغير الذي بداخل كلاس ال state


BlocBuilder<ProductsBloc,ProductsState>
 من الضروري تحديد الشي الذي باتستمع له على الترتيب هذا


 emit () عملها مثل ال setState


 GetAllProductsEvent & RefreshProductsEvent ينتموا لل ProductsEvent لذلك ماعاد نكتبهمش يكفي نعمل if
 بدلا من عمل
 on<GetAllProductsEvent>((){


 }

 on<RefreshProductsEvent>((){


 }


 */


class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProductsUsecase GetAllProducts;//callable object


  ProductsBloc({required this.GetAllProducts}) : super(ProductsInitial()) {// داخل السوبر نضع الحاله الابتدائية


    on<ProductsEvent>((event, emit) async{//دالة تابعه للكلاس Bloc نحط فيها كل الحالات

      if(event is GetAllProductsEvent){// اذا الحدث المراد هو جلب المنتجات اذا قم بتنفيذ حالة الloading ثم هات المنتجات من ال usecase

        emit(LoadingProductsState());

        final failureOrProducts=await GetAllProducts();//from usecase

        failureOrProducts.fold(//هذه الدالة هي تنفيذ لل Either<> يعني Either ترجع القيم الخاطئة ام الصحيحه والفارغة عن طريقها

          /*
          failureOrProducts
          هذا المتغير يحمل هذا النوع من القيم
          Either<Failure, List<ProductEntity>>
           */


          //الجزء الايسر

            (failure){//اي في حال دوث خطأ عند جلب المنتجات رجع لي حالة الفشل

              emit(ErrorProductsState(message: mapFailureToMessage(failure)));


            },
            //الجزء الايمن
            (products){//وفي حال النجاح رجع لنا حالة جلب المنتجات

              emit(LoadedProductsState(Products: products));



            }


        );





      }

      else if(event is RefreshProductsEvent){


        emit(LoadingProductsState());

        final failureOrProducts=await GetAllProducts();

        failureOrProducts.fold(//هذه الدالة هي تنفيذ لل Either<> يعني Either ترجع القيم الخاطئة ام الصحيحه والفارغة عن طريقها

          /*
          failureOrProducts
          هذا المتغير يحمل هذا النوع من القيم
          Either<Failure, List<ProductEntity>>
           */


          //الجزء الايسر

                (failure){//اي في حال دوث خطأ عند جلب المنتجات رجع لي حالة الفشل

              emit(ErrorProductsState(message: mapFailureToMessage(failure)));


            },
            //الجزء الايمن
                (products){//وفي حال النجاح رجع لنا حالة جلب المنتجات

              emit(LoadedProductsState(Products: products));



            }


        );




      }

    }

    
    );
    
    

  }

  String mapFailureToMessage(Failure failure){

    switch(failure.runtimeType){//failure.runtimeType  تقارن نوع الخطأ حسب الكلاسات الاخطاء الي انشانها في core

      case OfflineFailure:
        return OfflineFailureMessage;

      case ServerFailure:
        return ServerFailureMessage;

      default:
        return "Unexpected Error , Please try again later ..";



    }



  }



}
