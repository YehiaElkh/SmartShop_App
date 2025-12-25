import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice {
    final price =
        double.tryParse(product.price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
    return price * quantity;
  }
}
