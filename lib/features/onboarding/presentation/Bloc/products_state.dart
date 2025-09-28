part of 'products_bloc.dart';


//State هي البيانات المتغيره في الصفحه مثلا لو عندنا عداد فالمتغير يكون هو ال Text
//او نقدر نقول عن هذه الصفحه هي حالات التغير التي تحدث بالصفحه

//دائما تكون هذه الكلاسات فارغة ولاتحتوي سوى على المتغيرات التي سوف نستخدمها بداخل ال event

// Equatable الفائدة منها انه لايتم عمل rebuild طالما لايوجد تغيير مما يحسن الاداء ..بمعنى انها تعمل مقارنات

sealed class ProductsState extends Equatable {
  const ProductsState();
}

final class ProductsInitial extends ProductsState {
  @override
  List<Object> get props => [];//بسبب ال Equatable نضيف اي شيء داخل الكلاس من متغيرات وغيره بداخل ال prop
}


class LoadingProductsState extends ProductsState{
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();


}


class LoadedProductsState extends ProductsState{//الكلاس الذي سوف يحمل المنتجات


  final List<ProductEntity> Products;

  LoadedProductsState({required this.Products});

  @override
  // TODO: implement props
  List<Object?> get props => [Products];


}

class ErrorProductsState extends ProductsState{//


  final String message;

  ErrorProductsState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];


}


