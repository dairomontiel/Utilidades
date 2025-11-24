// lib/models/shopping_cart_model.dart
class Product {
  String name;
  double price;
  Product(this.name, this.price);
}

class ShoppingCart {
  final List<Product> _items = [];
  static const double taxRate = 0.15;

  List<Product> get items => _items;

  void addProduct(Product product) {
    _items.add(product);
  }

  void removeProduct(Product product) {
    _items.remove(product);
  }

  double calculateSubtotal() {
    return _items.fold(0.0, (sum, item) => sum + item.price);
  }

  double calculateTotal(double discountPercentage) {
    double subtotal = calculateSubtotal();
    double subtotalWithDiscount = subtotal * (1 - discountPercentage / 100);
    double total = subtotalWithDiscount * (1 + taxRate);
    return double.parse(total.toStringAsFixed(2));
  }
}
