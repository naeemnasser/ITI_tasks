import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';
import '../../repositories/cart_repository.dart';
import '../../repositories/auth_repository.dart';
import '../../models/cart_item.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _cartRepository;
  final AuthRepository _authRepository;

  CartCubit(this._cartRepository, this._authRepository) : super(CartInitial());

  void loadCart() {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) return;

    emit(CartLoading());

    _cartRepository
        .getCartStream(uid)
        .listen(
          (snapshot) {
            final items = snapshot.docs
                .map((doc) => CartItem.fromDoc(doc))
                .toList();
            emit(CartLoaded(items));
          },
          onError: (e) {
            emit(CartError(e.toString()));
          },
        );
  }

  Future<void> addToCart(Map<String, dynamic> data, String productId) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) return;
    await _cartRepository.addToCart(uid, data, productId);
  }

  Future<void> removeFromCart(String productId) async {
    final uid = _authRepository.currentUser?.uid;
    if (uid == null) return;
    await _cartRepository.removeFromCart(uid, productId);
  }
}
