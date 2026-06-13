import 'package:flutter/cupertino.dart';
import 'package:semana08_pantallas/screens/product_list_screen.dart';
import 'package:semana08_pantallas/screens/product_registration_screen.dart';
import 'package:semana08_pantallas/screens/profile_screen.dart';
import 'package:semana08_pantallas/theme/app_theme.dart';

/// Pantalla principal con navegación inferior nativa iOS (CupertinoTabBar).
/// Reemplaza al Scaffold + AppBar + GridView de Material Design.
class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  /// Muestra el CupertinoActionSheet de confirmación de cierre de sesión.
  void _showLogoutSheet(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: const Text('Cerrar Sesión'),
        message: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(ctx);
              // Elimina todo el historial y va al login
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: const Text('Cerrar Sesión'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancelar'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        activeColor: AppColors.systemBlue,
        inactiveColor: CupertinoColors.systemGrey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            activeIcon: Icon(CupertinoIcons.house_fill),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.cube_box),
            activeIcon: Icon(CupertinoIcons.cube_box_fill),
            label: 'Productos',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_circle),
            activeIcon: Icon(CupertinoIcons.person_circle_fill),
            label: 'Perfil',
          ),
        ],
      ),
      tabBuilder: (tabContext, index) {
        switch (index) {
          case 0:
            return _HomeTab(
              onLogout: () => _showLogoutSheet(context),
            );
          case 1:
            return ProductListScreen();
          case 2:
            return const ProfileScreen();
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Tab 0 — Pantalla de Inicio
// ────────────────────────────────────────────────────────────────────────────

class _HomeTab extends StatelessWidget {
  final VoidCallback onLogout;

  const _HomeTab({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menú Principal'),
        border: null,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Encabezado ────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '¡Hola! 👋',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: CupertinoTheme.of(context)
                            .textTheme
                            .textStyle
                            .color,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '¿Qué deseas hacer hoy?',
                      style: TextStyle(
                        fontSize: 16,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Acciones rápidas (CupertinoListSection) ───────────────
              CupertinoListSection.insetGrouped(
                header: const Text('ACCIONES RÁPIDAS'),
                children: [
                  // Registrar producto
                  CupertinoListTile.notched(
                    leading: _AppIconContainer(
                      color: AppColors.systemBlue,
                      icon: CupertinoIcons.plus_circle_fill,
                    ),
                    title: const Text('Registrar Producto'),
                    subtitle: const Text('Agregar nuevo producto al sistema'),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () => Navigator.of(context, rootNavigator: true).push(
                      CupertinoPageRoute(
                        builder: (_) => const ProductRegistrationScreen(),
                      ),
                    ),
                  ),

                  // Ver lista
                  CupertinoListTile.notched(
                    leading: _AppIconContainer(
                      color: AppColors.systemGreen,
                      icon: CupertinoIcons.list_bullet,
                    ),
                    title: const Text('Lista de Productos'),
                    subtitle: const Text('Ver todos los productos registrados'),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () => Navigator.of(context, rootNavigator: true).push(
                      CupertinoPageRoute(
                        builder: (_) => ProductListScreen(),
                      ),
                    ),
                  ),
                ],
              ),

              // ── Cuenta ────────────────────────────────────────────────
              CupertinoListSection.insetGrouped(
                header: const Text('CUENTA'),
                children: [
                  CupertinoListTile.notched(
                    leading: _AppIconContainer(
                      color: AppColors.systemRed,
                      icon: CupertinoIcons.square_arrow_right,
                    ),
                    title: const Text(
                      'Cerrar Sesión',
                      style: TextStyle(
                        color: CupertinoColors.destructiveRed,
                      ),
                    ),
                    onTap: onLogout,
                  ),
                ],
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

/// Contenedor cuadrado con icono estilo app nativa de iOS (Settings app).
class _AppIconContainer extends StatelessWidget {
  final Color color;
  final IconData icon;

  const _AppIconContainer({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Icon(icon, color: CupertinoColors.white, size: 18),
    );
  }
}
