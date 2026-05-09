import 'package:flutter/material.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  void _logout(BuildContext context) {
    // Navigator.pushNamedAndRemoveUntil elimina todo el historial de rutas y va a la nueva
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Text(
              '¿Qué deseas hacer hoy?',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: 24,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _MenuCard(
                    title: 'Registro de\nProductos',
                    icon: Icons.add_box_outlined,
                    color: Colors.blue.shade700,
                    onTap: () => Navigator.pushNamed(context, '/register_product'),
                  ),
                  _MenuCard(
                    title: 'Lista de\nProductos',
                    icon: Icons.list_alt,
                    color: Colors.green.shade600,
                    onTap: () => Navigator.pushNamed(context, '/list_product'),
                  ),
                  _MenuCard(
                    title: 'Mi Perfil',
                    icon: Icons.person_outline,
                    color: Colors.purple.shade600,
                    onTap: () => Navigator.pushNamed(context, '/profile'),
                  ),
                  _MenuCard(
                    title: 'Cerrar Sesión',
                    icon: Icons.logout,
                    color: Colors.red.shade600,
                    onTap: () => _logout(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: color.withOpacity(0.2),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.white),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
