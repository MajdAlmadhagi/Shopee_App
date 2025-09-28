import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:tasks/core/Network/network_info.dart';
import 'package:tasks/features/onboarding/presentation/pages/product_details.dart';

import '../../../../core/widgets/CustomLoadingWidget.dart';
import '../../data/data sources/product_remote_datasource.dart';
import '../../data/repositories/product_repositoryimpl.dart';
import '../../domain/UseCases/getProduct.dart';
import '../Bloc/products_bloc.dart';
import '../widgets/CustomCursorSlider.dart';
import '../widgets/CustomGridWidget.dart';
import '../widgets/CustomNavigationBar.dart';
import '../widgets/MessageDisplayWidget.dart';

class FlashSalePage extends StatelessWidget {



  const FlashSalePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;


    return BlocProvider(
      create: (_) =>
          ProductsBloc(
              GetAllProducts: GetProductsUsecase( //ProductsRepositoryimpl  GetProductsUsecase   هو يعتبر انشاء غرض او كائن من الكلاس من خلال عمل الكونستراكتور
                  ProductsRepositoryimpl(
                      remoteDataSource: ProdcuctRemoteDataSourceimpl(),
                      networkinfo: Networkinfoimpl(
                          InternetConnectionChecker.instance)


                  )


              )


          )..add(GetAllProductsEvent()),

/*
      //..add(GetAllProductsEvent()) نعمل هذه الدالة بعد الbloc الخاص بنا
       وهذا عندما نريد حصول حدث ابتدائي للتطبيق وهنا اخترنا حدث جلب البيانات والا سوف يبقى على حالة الLoading طالما لم يتحقق اي state

ProductsBloc({required this.GetAllProducts}) : super(ProductsInitial())
 اي بمعنى لو لم نحدد الحدث الابتدائي  فا سيأخذ ProductsInitial وهو افتراضي لايرجع شي

 فمثلا لو معانا عداد فالحدث الابتدائي هنا هو ان يكون العداد ب 0 فنقوم بنفس الشيء وبنفس المكان
 */


      child: Scaffold(
        backgroundColor: Colors.white,
        //bottomNavigationBar: CustomNavBarWidget(),
        body: SafeArea(
          child: Stack(



            children: [



              Positioned(
                top: 0,
                right: 0,
                child: Image.asset(
                  'images/bubble 02.png', // الصورة السماوية (الأفتح)
                  width: screenWidth * 0.7, // تحكم في الحجم بناءً على عرض الشاشة
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top:0, // أزحها لأسفل قليلاً لتكون أسفل الأولى
                right: 0,
                child: Image.asset(
                  'images/bubble01.png', // الصورة الزرقاء (الأغمق)
                  width: screenWidth * 0.5, // تحكم في الحجم بناءً على عرض الشاشة
                  fit: BoxFit.cover,
                ),
              ),













              ListView(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                children: [



                  //Image.asset("images/bubble01.png"),





                  const SizedBox(height: 24),
                  // شريط علوي مع المؤقت
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Flash Sale',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),


                            const Text(
                              'Choose Your Discount',
                              style: TextStyle(
                                fontSize: 16,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),


                          ],
                        ),
                        const Spacer(),
                        Icon(Icons.timer_outlined),
                        VerticalDivider(width: 7,),
                        _TimerWidget(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // شريط Tabs للفلاتر
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _TabChip(label: 'All', isActive: false),
                          _TabChip(label: '10%', isActive: false),
                          _TabChip(label: '20%', isActive: true),
                          _TabChip(label: '30%', isActive: false),
                          _TabChip(label: '40%', isActive: false),
                          _TabChip(label: '50%', isActive: false),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: CustomCursorSlider(

                      height: 155,
                      itemsList: [


                      Container(
                        width: double.infinity,
                        height: 150,
                        decoration: BoxDecoration(

                          color: const Color(0xFFFFF6E5),
                          borderRadius: BorderRadius.circular(20),
                          image: const DecorationImage(
                            image: NetworkImage(
                                'https://images.pexels.com/photos/1036623/pexels-photo-1036623.jpeg?auto=compress&w=400'),
                            fit: BoxFit.cover,
                            alignment: Alignment.centerRight,
                            //opacity: 0.2,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              right: 10,
                              bottom: 10,
                              child:
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8,
                                    vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'Live',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),


                            ),
                          ],
                        ),
                      )









                    ],),
                  ),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '20% Discount',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),


                        IconButton(onPressed: () {}, icon: Icon(Icons.tune)),


                      ],
                    ),
                  ),


                  // شبكة المنتجات مع الخصومات
                  BlocBuilder<ProductsBloc, ProductsState>(
                    builder: (context, state) {

                      if(state is LoadingProductsState){

                        return CustomLoadingWidget();//ويدجيت عامة

                      }

                      else if(state is LoadedProductsState){

                        return CustomGridWidget(Products:state.Products,

                        );//من ملف الstate

                      }

                      //   return RefreshIndicator(//للعمل refresh للمنتجات
                      //
                      //       onRefresh:(){
                      //
                      //         print("refreshed");
                      //         return onRefresh(context);
                      //       },
                      //
                      //
                      //
                      //
                      //       //لازم يكون فيها ال child قابل للسحب كما في حالتنا
                      //       child: CustomGridWidget(Products:state.Products,));//من ملف الstate
                      //
                      // }


                      else if(state is ErrorProductsState){


                        return MessageDisplayWidget(Message:state.message,);

                      }
                      //في حال ماتحقق شي
                      return CustomLoadingWidget();
                    },
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Future<void> onRefresh(BuildContext context)async {

    BlocProvider.of<ProductsBloc>(context).add(RefreshProductsEvent());//وظيفة هذا الامر هي عمل حدث معين مثلا عند التحديث او عند الضغط على زر


  }


}

class _TimerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TimerBox(label: '00'),
        const SizedBox(width: 4),
        _TimerBox(label: '36'),
        const SizedBox(width: 4),
        _TimerBox(label: '58'),
      ],
    );
  }
}

class _TimerBox extends StatelessWidget {
  final String label;

  const _TimerBox({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _TabChip({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2256F2) : const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.black54,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }





}

const List<Map<String, dynamic>> _discountProducts = [//تجريبيه
  {
    'img': 'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=400',
    'discount': '20%',
    'title': '20% Discount',
    'price': 16.00,
    'oldPrice': 20.00,
  },
  {
    'img': 'https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=400',
    'discount': '20%',
    'title': '20% Discount',
    'price': 16.00,
    'oldPrice': 20.00,
  },
  {
    'img': 'https://images.pexels.com/photos/1139745/pexels-photo-1139745.jpeg?auto=compress&w=400',
    'discount': '20%',
    'title': '20% Discount',
    'price': 16.00,
    'oldPrice': 20.00,
  },
  {
    'img': 'https://images.pexels.com/photos/1139744/pexels-photo-1139744.jpeg?auto=compress&w=400',
    'discount': '20%',
    'title': '20% Discount',
    'price': 16.00,
    'oldPrice': 20.00,
  },
];
