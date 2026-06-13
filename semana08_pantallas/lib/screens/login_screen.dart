import 'package:flutter/cupertino.dart';
import 'package:semana08_pantallas/theme/app_theme.dart';
import 'package:semana08_pantallas/widgets/custom_button.dart';
import 'package:semana08_pantallas/widgets/custom_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Valida los campos y muestra los errores inline (patrón iOS).
  bool _validate() {
    bool valid = true;
    setState(() {
      if (_emailController.text.trim().isEmpty) {
        _emailError = 'Por favor ingresa tu correo electrónico';
        valid = false;
      } else {
        _emailError = null;
      }
      if (_passwordController.text.trim().isEmpty) {
        _passwordError = 'Por favor ingresa tu contraseña';
        valid = false;
      } else {
        _passwordError = null;
      }
    });
    return valid;
  }

  void _login() {
    if (_validate()) {
      // pushReplacementNamed: el usuario no puede volver al login con el swipe
      Navigator.pushReplacementNamed(context, '/main_menu');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        MediaQuery.platformBrightnessOf(context) == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: isDark
          ? AppColors.secondarySystemBackgroundDark
          : AppColors.secondarySystemBackground,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Ícono / Logo ──────────────────────────────────────────
                Container(
                  width: 96,
                  height: 96,
                  margin: const EdgeInsets.only(bottom: 32),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.systemBlue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    CupertinoIcons.lock_shield_fill,
                    size: 52,
                    color: AppColors.systemBlue,
                  ),
                ),

                // ── Título ────────────────────────────────────────────────
                Text(
                  'Bienvenido',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.labelDark : AppColors.label,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Inicia sesión para continuar',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark
                        ? CupertinoColors.systemGrey
                        : CupertinoColors.systemGrey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 48),

                // ── Campos ────────────────────────────────────────────────
                CustomInputField(
                  controller: _emailController,
                  label: 'Correo Electrónico',
                  hint: 'ejemplo@correo.com',
                  icon: CupertinoIcons.mail,
                  keyboardType: TextInputType.emailAddress,
                  errorText: _emailError,
                  onChanged: (_) {
                    if (_emailError != null) setState(() => _emailError = null);
                  },
                ),

                CustomInputField(
                  controller: _passwordController,
                  label: 'Contraseña',
                  hint: '••••••••',
                  icon: CupertinoIcons.lock,
                  isPassword: true,
                  errorText: _passwordError,
                  onChanged: (_) {
                    if (_passwordError != null) {
                      setState(() => _passwordError = null);
                    }
                  },
                ),

                const SizedBox(height: 28),

                // ── Botón principal ───────────────────────────────────────
                CustomButton(
                  text: 'Iniciar Sesión',
                  icon: CupertinoIcons.arrow_right_circle_fill,
                  onPressed: _login,
                ),

                const SizedBox(height: 20),

                // ── Enlace de recuperación (estilo iOS) ───────────────────
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(
                      color: AppColors.systemBlue,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onPressed: () {/* Pendiente de implementar */},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
