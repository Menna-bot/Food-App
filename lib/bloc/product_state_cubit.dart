import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:training_flutter/product_item.dart';
part 'product_state_state.dart';

class ProductStateCubit extends Cubit<ProductState> {
  ProductStateCubit() : super(ProductInitial());
  List<ProductItem> products = [];
  void getProduct(){
    emit(ProductLoading());
    try{
      emit(ProductSuccess([]));
    }catch(e){
      emit(ProductError(e.toString()));
    }
  }
  void addProduct(ProductItem item){
    products.add(item);
    emit(ProductSuccess(List.from(products)));
  }
}