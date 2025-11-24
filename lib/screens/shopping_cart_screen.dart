// lib/screens/shopping_cart_screen.dart
import 'package:flutter/material.dart';
import '../models/shopping_cart_model.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final ShoppingCart _cart = ShoppingCart();
  double _discount = 0.0;
  final List<Product> _availableProducts = [
    Product('Laptop', 1200.00),
    Product('Mouse', 25.50),
    Product('Teclado', 75.99),
  ];

  void _updateState() => setState(() {});

  @override
  Widget build(BuildContext context) {
    double subtotal = _cart.calculateSubtotal();
    double total = _cart.calculateTotal(_discount);
    double tax = subtotal * ShoppingCart.taxRate;

    return Scaffold(
      appBar: AppBar(title: const Text('6. Carrito de Compras')),
      body: Column(
        children: <Widget>[
          Expanded(child: _buildProductList()),
          const Divider(),
          _buildSummary(subtotal, total, tax),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.all(10.0),
          child: Text(
            'Productos Disponibles',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        ..._availableProducts
            .map(
              (p) => ListTile(
                title: Text(p.name),
                subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.add, color: Colors.green),
                  onPressed: () {
                    _cart.addProduct(p);
                    _updateState();
                  },
                ),
              ),
            )
            .toList(),
        const Divider(height: 30),
        const Padding(
          padding: EdgeInsets.all(10.0),
          child: Text(
            'Tu Carrito',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        ..._cart.items
            .map(
              (p) => ListTile(
                title: Text(p.name),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () {
                    _cart.removeProduct(p);
                    _updateState();
                  },
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildSummary(double subtotal, double total, double tax) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Descuento (%)',
              suffixText: '%',
              border: const OutlineInputBorder(),
            ),
            onChanged: (value) {
              final double? newDiscount = double.tryParse(value);
              _discount =
                  (newDiscount != null &&
                      newDiscount >= 0 &&
                      newDiscount <= 100)
                  ? newDiscount
                  : 0.0;
              _updateState();
            },
          ),
          const SizedBox(height: 10),
          _buildSummaryRow('Subtotal', subtotal),
          _buildSummaryRow('Impuestos (15%)', tax),
          _buildSummaryRow('TOTAL', total, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
