import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/product_repository.dart';
import 'products_state.dart';
import '../../repositories/api_to_firebase_repository.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepository _productRepository;
  final ApiToFirebaseRepository _apiRepo;
  bool _importAttempted = false;

  ProductsCubit(this._productRepository, this._apiRepo)
      : super(ProductsInitial());

  void loadProducts() {
    emit(ProductsLoading());
    _productRepository.getProductsStream().listen(
      (products) async {
        if (products.isEmpty) {
          try {
            // Show API data immediately
            final apiProducts = await _apiRepo.fetchProductsList();
            if (apiProducts.isNotEmpty) {
              emit(ProductsLoaded(apiProducts));
            } else {
              emit(ProductsLoaded(products));
            }
            // Try to seed Firestore in background
            await _apiRepo.importProductsFromApi();
            return; // avoid emitting below again
          } catch (_) {
            // If API retrieval fails, still emit current (empty) list
            emit(ProductsLoaded(products));
            return;
          }
        }
        // If Firestore has only a few products (e.g., 3), perform a one-time
        // background import to upsert the full catalog.
        if (!_importAttempted && products.length < 20) {
          _importAttempted = true;
          try {
            await _apiRepo.importProductsFromApi();
          } catch (_) {
            // Ignore errors; the stream will continue to emit what exists.
          }
        }
        // Normal flow when Firestore has products
        emit(ProductsLoaded(products));
      },
      onError: (e) {
        emit(ProductsError(e.toString()));
      },
    );
  }
}
