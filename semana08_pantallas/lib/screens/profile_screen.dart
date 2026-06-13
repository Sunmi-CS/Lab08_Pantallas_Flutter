import 'package:flutter/cupertino.dart';
import 'package:semana08_pantallas/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        MediaQuery.platformBrightnessOf(context) == Brightness.dark;

    return CupertinoPageScaffold(
      // CupertinoNavigationBar — reemplaza AppBar
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
        border: null,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ── Cabecera de perfil ────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.secondarySystemBackgroundDark
                      : AppColors.secondarySystemBackground,
                ),
                child: Column(
                  children: [
                    // Avatar estilo iOS
                    Stack(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark
                                ? const Color(0xFF3A3A3C)
                                : CupertinoColors.systemGrey5,
                            border: Border.all(
                              color: AppColors.systemBlue,
                              width: 3,
                            ),
                          ),
                          child: const Icon(
                            CupertinoIcons.person_fill,
                            size: 54,
                            color: CupertinoColors.systemGrey,
                          ),
                        ),
                        // Botón de edición superpuesto
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: AppColors.systemBlue,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              CupertinoIcons.pencil,
                              color: CupertinoColors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Nombre completo
                    Text(
                      'Sunmi Alison Casaño Suarez',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.labelDark : AppColors.label,
                        letterSpacing: -0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),

                    // Badge de rol
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.systemBlue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Estudiante',
                        style: TextStyle(
                          color: AppColors.systemBlue,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Información personal (CupertinoListSection) ───────────
              CupertinoListSection.insetGrouped(
                header: const Text('INFORMACIÓN PERSONAL'),
                children: [
                  _buildInfoTile(
                    icon: CupertinoIcons.person,
                    color: AppColors.systemBlue,
                    title: 'Nombres',
                    value: 'Sunmi Alison',
                  ),
                  _buildInfoTile(
                    icon: CupertinoIcons.tag,
                    color: AppColors.systemGreen,
                    title: 'Apellidos',
                    value: 'Casaño Suarez',
                  ),
                  _buildInfoTile(
                    icon: CupertinoIcons.heart_fill,
                    color: AppColors.systemRed,
                    title: 'Edad',
                    value: '20 años',
                  ),
                  _buildInfoTile(
                    icon: CupertinoIcons.calendar,
                    color: AppColors.systemOrange,
                    title: 'Fecha de Nacimiento',
                    value: '10/05/2005',
                  ),
                ],
              ),

              // ── Configuraciones adicionales ───────────────────────────
              CupertinoListSection.insetGrouped(
                header: const Text('CONFIGURACIÓN'),
                children: [
                  CupertinoListTile.notched(
                    leading: _iconContainer(
                      CupertinoIcons.bell_fill,
                      AppColors.systemRed,
                    ),
                    title: const Text('Notificaciones'),
                    trailing: CupertinoSwitch(
                      value: true,
                    activeTrackColor: AppColors.systemBlue,
                      onChanged: (val) {},
                    ),
                  ),
                  CupertinoListTile.notched(
                    leading: _iconContainer(
                      CupertinoIcons.moon_fill,
                      AppColors.systemPurple,
                    ),
                    title: const Text('Modo Oscuro'),
                    trailing: CupertinoSwitch(
                      value: MediaQuery.platformBrightnessOf(context) ==
                          Brightness.dark,
                    activeTrackColor: AppColors.systemBlue,
                      onChanged: (val) {},
                    ),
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

  /// Construye una fila de información estilo iOS Settings.
  Widget _buildInfoTile({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return CupertinoListTile.notched(
      leading: _iconContainer(icon, color),
      title: Text(title),
      additionalInfo: Text(
        value,
        style: const TextStyle(
          color: CupertinoColors.systemGrey,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const CupertinoListTileChevron(),
    );
  }

  Widget _iconContainer(IconData icon, Color color) {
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
