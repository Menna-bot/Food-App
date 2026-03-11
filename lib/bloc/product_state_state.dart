part of 'product_state_cubit.dart';

@immutable
abstract class ProductState {}
class ProductInitial extends ProductState{}
class ProductLoading extends ProductState{}
class ProductSuccess extends ProductState{
  final List<ProductItem> product;
  ProductSuccess(this.product);
}
class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
}