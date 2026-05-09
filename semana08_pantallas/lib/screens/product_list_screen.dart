import 'package:flutter/material.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Laptop XPS 15',
      'description': 'Laptop de alto rendimiento para desarrolladores',
      'price': 1500.00,
      'icon': Icons.laptop_mac,
    },
    {
      'name': 'Smartphone Galaxy S23',
      'description': 'Teléfono inteligente de última generación',
      'price': 899.99,
      'icon': Icons.smartphone,
    },
    {
      'name': 'Auriculares Noise Cancelling',
      'description': 'Auriculares Bluetooth con cancelación de ruido activa',
      'price': 250.50,
      'icon': Icons.headphones,
    },
    {
      'name': 'Monitor 4K 27"',
      'description': 'Monitor Ultra HD ideal para diseño gráfico',
      'price': 400.00,
      'icon': Icons.monitor,
    },
    {
      'name': 'Teclado Mecánico',
      'description': 'Teclado mecánico RGB switches red',
      'price': 120.00,
      'icon': Icons.keyboard,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Productos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  product['icon'] as IconData,
                  color: Theme.of(context).primaryColor,
                  size: 28,
                ),
              ),
              title: Text(
                product['name'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  product['description'] as String,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              trailing: Text(
                '\$${(product['price'] as double).toStringAsFixed(2)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
