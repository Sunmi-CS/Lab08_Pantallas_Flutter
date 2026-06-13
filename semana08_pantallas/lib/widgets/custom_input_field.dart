import 'package:flutter/cupertino.dart';

/// Campo de texto estilo iOS nativo.
/// Reemplaza TextFormField + InputDecoration de Material Design.
/// La validación se maneja externamente vía [errorText].
class CustomInputField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData? icon;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? errorText;
  final VoidCallback? onTap;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  const CustomInputField({
    super.key,
    required this.label,
    this.hint = '',
    this.icon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.errorText,
    this.onTap,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.isNotEmpty;
    final bool isDark =
        MediaQuery.platformBrightnessOf(context) == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Etiqueta superior (estilo iOS)
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: isDark
                  ? CupertinoColors.secondaryLabel.darkColor
                  : CupertinoColors.secondaryLabel,
            ),
          ),
          const SizedBox(height: 6),

          // Campo de texto Cupertino
          CupertinoTextField(
            controller: controller,
            obscureText: isPassword,
            keyboardType: keyboardType,
            onTap: onTap,
            readOnly: readOnly,
            onChanged: onChanged,
            enableInteractiveSelection: !readOnly,
            placeholder: hint,
            prefix: icon != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Icon(
                      icon,
                      color: CupertinoColors.systemBlue,
                      size: 20,
                    ),
                  )
                : null,
            padding: EdgeInsets.only(
              left: icon != null ? 8 : 14,
              right: 14,
              top: 14,
              bottom: 14,
            ),
            decoration: BoxDecoration(
              color: CupertinoColors.systemBackground.resolveFrom(context),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: hasError
                    ? CupertinoColors.systemRed
                    : isDark
                        ? const Color(0xFF38383A)
                        : const Color(0xFFC6C6C8),
                width: hasError ? 1.5 : 0.8,
              ),
            ),
            style: TextStyle(
              fontSize: 16,
              color: isDark ? CupertinoColors.white : CupertinoColors.black,
            ),
            placeholderStyle: const TextStyle(
              color: CupertinoColors.placeholderText,
              fontSize: 16,
            ),
          ),

          // Mensaje de error (similar a iOS form validation)
          if (hasError) ...[
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(
                  CupertinoIcons.exclamationmark_circle_fill,
                  color: CupertinoColors.systemRed,
                  size: 13,
                ),
                const SizedBox(width: 4),
                Text(
                  errorText!,
                  style: const TextStyle(
                    color: CupertinoColors.systemRed,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
