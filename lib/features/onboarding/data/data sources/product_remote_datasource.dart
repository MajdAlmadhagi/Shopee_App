import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:tasks/core/errors/exceptions.dart';
import 'package:tasks/features/onboarding/data/model/product_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/errors/failures.dart';

abstract class ProdcuctRemoteDataSource{

  Future<List<ProductModel>> getAllProducts(); //List<ProductModel> خليناها يرجع قائمة من الكلاس هذا وليس الكلاس ProductEntity لاننا في طبقة ال data
  Future<Unit> addProducts(ProductModel productmodel);
  Future<Unit> deleteProducts(int id);

}

const ApiUrl="https://fakestoreapi.com";

class ProdcuctRemoteDataSourceimpl implements ProdcuctRemoteDataSource{



  @override
  Future<List<ProductModel>> getAllProducts()async {
    //from api


    //1- نحدد العملية هل ارسال ام استقبال ام تعديل وغيره
    final response=await http.get(
        Uri.parse(ApiUrl+"/products/"),

        headers:{//تعني ان البيانات التي اريدها او سوف ارسلها من نوع json لكي يفهم
          "Content-Type":"application/json"

        }
        );

    //2-نقوم بفك تشفير البيانات الجايه ك ماب وتحويلها الى قائمة من الكائن ProductsModel
    if(response.statusCode==200){


       final List decodedJson= json.decode(response.body) as List;//حاليا هي list of map عاده

      // if(decodedJson['status']=='success')

      final List<ProductModel> productmodels=decodedJson.map((jsonProductModel)=>ProductModel.fromJson(jsonProductModel)).toList();

      return productmodels;


    }
    else{//في حال كانت النتيجه غير سليمه

      throw ServerException();
    }




    // TODO: implement getAllProducts
    throw UnimplementedError();
  }


  @override
  Future<Unit> addProducts(ProductModel productmodel) async{

    //from api


    //1- نحدد العملية هل ارسال ام استقبال ام تعديل وغيره
    final response=await http.post(
        Uri.parse(ApiUrl+"/products/"),

        body:{
          "title":productmodel.title,
          "description":productmodel.description,

          "price":productmodel.price,

          "image":productmodel.image,

        },

        headers:{//تعني ان البيانات التي اريدها او سوف ارسلها من نوع json لكي يفهم
          "Content-Type":"application/json"

        }
    );

    if(response.statusCode==201){

      return Future.value(unit);//اذا كانت عملية الاضافة ناجحه ولا ترجع شي


    }
    else{//في حال ماحصلت اضافة

      throw ServerException();
    }





    // TODO: implement addProducts
    throw UnimplementedError();
  }

  @override
  Future<Unit> deleteProducts(int id) async{



    //from api


    //1- نحدد العملية هل ارسال ام استقبال ام تعديل وغيره
    final response=await http.delete(
        Uri.parse(ApiUrl+"/products/${id.toString()}"),

        headers:{//تعني ان البيانات التي اريدها او سوف ارسلها من نوع json لكي يفهم
          "Content-Type":"application/json"

        }
    );

    if(response.statusCode==200){

      return Future.value(unit);


    }
    else{//في حال كانت النتيجه غير سليمه

      throw ServerException();
    }





    // TODO: implement deleteProducts
    throw UnimplementedError();
  }



}



/*
      final List<ProductModel> productmodels=decodedJson.map((jsonProductModel)=>ProductModel.fromJson(jsonProductModel)).toList();

يعني هذا السطر من خلال دالة الmap
مر على كل عناصر ال json التي هي ماب وقم بتخزينها داخلjsonProductModel ومن ثم رجع لي كونستراكتور التحويل
الى كائنات  ومن ثم حول كل هذه الكائنات الماب التي من نوع ProductModel  الى قائمة من الكائنات يتعامل معها ال dart

 */