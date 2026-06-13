import 'package:flutter/cupertino.dart';
import 'package:semana08_pantallas/screens/product_registration_screen.dart';
import 'package:semana08_pantallas/theme/app_theme.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Laptop XPS 15',
      'description': 'Laptop de alto rendimiento para desarrolladores',
      'price': 1500.00,
      'icon': CupertinoIcons.desktopcomputer,
      'color': AppColors.systemBlue,
    },
    {
      'name': 'Smartphone Galaxy S23',
      'description': 'Teléfono inteligente de última generación',
      'price': 899.99,
      'icon': CupertinoIcons.device_phone_portrait,
      'color': AppColors.systemGreen,
    },
    {
      'name': 'Auriculares Noise Cancelling',
      'description': 'Auriculares Bluetooth con cancelación de ruido activa',
      'price': 250.50,
      'icon': CupertinoIcons.headphones,
      'color': AppColors.systemPurple,
    },
    {
      'name': 'Monitor 4K 27"',
      'description': 'Monitor Ultra HD ideal para diseño gráfico',
      'price': 400.00,
      'icon': CupertinoIcons.tv,
      'color': AppColors.systemOrange,
    },
    {
      'name': 'Teclado Mecánico',
      'description': 'Teclado mecánico RGB switches red',
      'price': 120.00,
      'icon': CupertinoIcons.rectangle_grid_2x2,
      'color': AppColors.systemTeal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // CupertinoNavigationBar — reemplaza AppBar
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Lista de Productos'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.add_circled),
          onPressed: () => Navigator.of(context, rootNavigator: true).push(
            CupertinoPageRoute(
              builder: (_) => const ProductRegistrationScreen(),
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Encabezado de conteo
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Text(
                  '${products.length} productos disponibles',
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 13,
                  ),
                ),
              ),
            ),

            // Lista con estilo iOS insetGrouped
            SliverToBoxAdapter(
              child: CupertinoListSection.insetGrouped(
                children: products.asMap().entries.map((entry) {
                  final product = entry.value;
                  return _ProductListItem(product: product);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Item de producto con CupertinoContextMenu (press and hold)
// ────────────────────────────────────────────────────────────────────────────

class _ProductListItem extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductListItem({required this.product});

  @override
  Widget build(BuildContext context) {
    final tile = CupertinoListTile.notched(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: product['color'] as Color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          product['icon'] as IconData,
          color: CupertinoColors.white,
          size: 20,
        ),
      ),
      title: Text(
        product['name'] as String,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        product['description'] as String,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        '\$${(product['price'] as double).toStringAsFixed(2)}',
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.systemBlue,
          fontSize: 15,
        ),
      ),
    );

    // CupertinoContextMenu — mantener presionado para ver opciones
    return CupertinoContextMenu.builder(
      actions: [
        CupertinoContextMenuAction(
          trailingIcon: CupertinoIcons.pencil,
          onPressed: () => Navigator.pop(context),
          child: const Text('Editar'),
        ),
        CupertinoContextMenuAction(
          trailingIcon: CupertinoIcons.share,
          onPressed: () => Navigator.pop(context),
          child: const Text('Compartir'),
        ),
        CupertinoContextMenuAction(
          isDestructiveAction: true,
          trailingIcon: CupertinoIcons.trash,
          onPressed: () => Navigator.pop(context),
          child: const Text('Eliminar'),
        ),
      ],
      builder: (ctx, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (_, __) => tile,
        );
      },
    );
  }
}
