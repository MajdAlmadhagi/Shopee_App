/*
//في هذه الملف او الكلاس يقوم بتنفيذ دوال او خدمات الdomain repository من خلال استخدام
البيانات القادمه من data sources

سواء كانت من api او كانت من local DB

 */
import 'package:dartz/dartz.dart';
import 'package:tasks/core/errors/exceptions.dart';

import 'package:tasks/core/errors/failures.dart';
import 'package:tasks/features/onboarding/data/data%20sources/product_remote_datasource.dart';

import 'package:tasks/features/onboarding/domain/Entity/product_entity.dart';

import '../../../../core/Network/network_info.dart';
import '../../domain/Repositories/product_repository.dart';

class ProductsRepositoryimpl implements  ProductsRepository{//implements   لكي يلتزم بتنفيذ كل الدوال التي بداخلProductsRepository


  final ProdcuctRemoteDataSource remoteDataSource;
  final Networkinfo networkinfo;

  ProductsRepositoryimpl({required this.remoteDataSource,required  this.networkinfo});


  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProducts() async{
    //from data sources

    if(await networkinfo.isConnected){


      try{//في حال كان هناك انترنت لكن حدث خطأ من سيرفر البيانات نفسه

        final  remoteProducts= await remoteDataSource.getAllProducts();//اذا كان في اتصال بالانترنت هات المنتجات من ال api


        return Right(remoteProducts);//اي في حال كان ايضا السيرفر تمام رجع لي الجزء الايمن والذي هو عبارة عن ProductModel



      }
      on ServerException{
        return Left(ServerFailure());
      }

    }
    else{
      return Left(OfflineFailure());


    }






    // TODO: implement getAllProducts
    throw UnimplementedError();
  }


  @override
  Future<Either<Failure, Unit>> addProducts(ProductEntity product) {
    //from data sources







    // TODO: implement addProducts
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> deleteProducts(int id)async {

    //from data sources


    if(await networkinfo.isConnected){


      try{//في حال كان هناك انترنت لكن حدث خطأ من سيرفر البيانات نفسه

        final  remoteProducts= await remoteDataSource.deleteProducts(id);//اذا كان في اتصال بالانترنت هات المنتجات من ال api


        return Right(unit);//اي في حال كان ايضا السيرفر تمام رجع لي الجزء الايمن والذي هو عبارة عن لاشيء



      }
      on ServerException{
        return Left(ServerFailure());
      }




    }
    
    


    // TODO: implement deleteProducts
    throw UnimplementedError();
  }





}