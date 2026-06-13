import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:semana08_pantallas/widgets/custom_button.dart';
import 'package:semana08_pantallas/widgets/custom_input_field.dart';

class ProductRegistrationScreen extends StatefulWidget {
  const ProductRegistrationScreen({super.key});

  @override
  State<ProductRegistrationScreen> createState() =>
      _ProductRegistrationScreenState();
}

class _ProductRegistrationScreenState
    extends State<ProductRegistrationScreen> {
  final _nameController        = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController       = TextEditingController();
  final _quantityController    = TextEditingController();
  final _dateController        = TextEditingController();

  // Estado de errores de validación
  String? _nameError;
  String? _descriptionError;
  String? _priceError;
  String? _quantityError;
  String? _dateError;

  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  // ── Selector de fecha Cupertino ──────────────────────────────────────────

  void _showDatePicker() {
    // Guarda la fecha actual por si el usuario cancela
    DateTime tempDate = _selectedDate;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => Container(
        height: 300,
        decoration: BoxDecoration(
          color: CupertinoColors.systemBackground.resolveFrom(ctx),
        ),
        child: Column(
          children: [
            // Barra de acciones superior
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGroupedBackground.resolveFrom(ctx),
                border: Border(
                  bottom: BorderSide(
                    color: CupertinoColors.separator.resolveFrom(ctx),
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(color: CupertinoColors.systemGrey),
                    ),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                  const Text(
                    'Fecha de Registro',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: const Text(
                      'Listo',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: CupertinoColors.systemBlue,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedDate = tempDate;
                        _dateController.text =
                            DateFormat('dd/MM/yyyy').format(_selectedDate);
                        _dateError = null;
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ],
              ),
            ),

            // CupertinoDatePicker — reemplaza showDatePicker de Material
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: _selectedDate,
                minimumDate: DateTime(2000),
                maximumDate: DateTime(2101),
                onDateTimeChanged: (date) => tempDate = date,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Validación manual (sin Form/FormState de Material) ───────────────────

  bool _validate() {
    bool valid = true;
    setState(() {
      _nameError        = _nameController.text.trim().isEmpty        ? 'Requerido' : null;
      _descriptionError = _descriptionController.text.trim().isEmpty ? 'Requerido' : null;
      _priceError       = _priceController.text.trim().isEmpty       ? 'Requerido' : null;
      _quantityError    = _quantityController.text.trim().isEmpty    ? 'Requerido' : null;
      _dateError        = _dateController.text.trim().isEmpty        ? 'Requerido' : null;

      if ([_nameError, _descriptionError, _priceError, _quantityError, _dateError]
          .any((e) => e != null)) {
        valid = false;
      }
    });
    return valid;
  }

  // ── Guardar producto → CupertinoAlertDialog de confirmación ─────────────

  void _saveProduct() {
    if (_validate()) {
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => CupertinoAlertDialog(
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.checkmark_circle_fill,
                color: CupertinoColors.systemGreen,
                size: 22,
              ),
              SizedBox(width: 8),
              Text('Producto Registrado'),
            ],
          ),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              'El producto fue registrado correctamente en el sistema.',
            ),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.pop(ctx);       // Cierra el diálogo
                Navigator.pop(context);   // Regresa a la pantalla anterior
              },
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );
    }
  }

  // ── UI ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // CupertinoNavigationBar — reemplaza AppBar
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Producto'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Encabezado de sección ────────────────────────────────
              const Text(
                'Detalles del Producto',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 24),

              // ── Campos de formulario ─────────────────────────────────
              CustomInputField(
                controller: _nameController,
                label: 'Nombre del Producto',
                hint: 'Ej. Laptop XPS 15',
                icon: CupertinoIcons.cube_box,
                errorText: _nameError,
                onChanged: (_) {
                  if (_nameError != null) setState(() => _nameError = null);
                },
              ),

              CustomInputField(
                controller: _descriptionController,
                label: 'Descripción',
                hint: 'Breve descripción del producto',
                icon: CupertinoIcons.doc_text,
                errorText: _descriptionError,
                onChanged: (_) {
                  if (_descriptionError != null) {
                    setState(() => _descriptionError = null);
                  }
                },
              ),

              // Precio y Cantidad en fila
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CustomInputField(
                      controller: _priceController,
                      label: 'Precio (S/.)',
                      hint: '0.00',
                      icon: CupertinoIcons.money_dollar,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      errorText: _priceError,
                      onChanged: (_) {
                        if (_priceError != null) {
                          setState(() => _priceError = null);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomInputField(
                      controller: _quantityController,
                      label: 'Cantidad',
                      hint: '0',
                      icon: CupertinoIcons.number,
                      keyboardType: TextInputType.number,
                      errorText: _quantityError,
                      onChanged: (_) {
                        if (_quantityError != null) {
                          setState(() => _quantityError = null);
                        }
                      },
                    ),
                  ),
                ],
              ),

              // Campo de fecha — abre CupertinoDatePicker al tocar
              CustomInputField(
                controller: _dateController,
                label: 'Fecha de Registro',
                hint: 'dd/mm/aaaa',
                icon: CupertinoIcons.calendar,
                readOnly: true,
                onTap: _showDatePicker,
                errorText: _dateError,
              ),

              const SizedBox(height: 36),

              // ── Botón guardar ────────────────────────────────────────
              CustomButton(
                text: 'Guardar Producto',
                icon: CupertinoIcons.checkmark_circle,
                onPressed: _saveProduct,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
