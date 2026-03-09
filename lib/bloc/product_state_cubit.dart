import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'product_state_state.dart';

class ProductStateCubit extends Cubit<ProductStateState> {
  ProductStateCubit() : super(ProductStateInitial());
}
