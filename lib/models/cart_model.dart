import 'product.dart';

class CartModel {
  static final CartModel _instance = CartModel._internal();
  factory CartModel() => _instance;
  CartModel._internal();

  final List<Product> items = [];

  void add(Product product) {
    if (!contains(product)) items.add(product);
  }

  void remove(Product product) {
    items.removeWhere((p) => p.id == product.id);
  }

  bool contains(Product product) {
    return items.any((p) => p.id == product.id);
  }

  void clear() => items.clear();

  double get total => items.fold(0.0, (sum, p) => sum + p.price);
}
