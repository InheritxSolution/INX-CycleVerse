import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';

class MockCartRepository implements CartRepository {
  final List<CartItem> _cartItems = [];

  @override
  Future<void> addToCart(Product product, {int quantity = 1}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(
        quantity: _cartItems[index].quantity + quantity,
      );
    } else {
      _cartItems.add(CartItem(product: product, quantity: quantity));
    }
  }

  @override
  Future<void> clearCart() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.clear();
  }

  @override
  Future<List<CartItem>> getCartItems() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_cartItems);
  }

  @override
  Future<void> removeFromCart(Product product) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cartItems.removeWhere((item) => item.product.id == product.id);
  }

  @override
  Future<void> updateQuantity(Product product, int quantity) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (quantity <= 0) {
      await removeFromCart(product);
      return;
    }
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(quantity: quantity);
    }
  }
}
