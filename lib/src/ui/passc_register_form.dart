import 'package:material_ui/material_ui.dart';

import '../contract/register_credentials.dart';
import '../contract/register_handler.dart';
import '../contract/register_result.dart';
import '../design/components/liquid_button.dart';
import '../design/components/liquid_text_field.dart';
import 'passc_register_texts.dart';

class PassCRegisterForm extends StatefulWidget {
  const PassCRegisterForm({
    required this.handler,
    this.onSuccess,
    this.texts = const PassCRegisterTexts(),
    super.key,
  });

  /// Quien decide adónde se envían los datos.
  final RegisterHandler handler;

  /// Se llama cuando el handler devuelve [RegisterSuccess].
  final void Function(RegisterSuccess result)? onSuccess;
  final PassCRegisterTexts texts;

  @override
  State<PassCRegisterForm> createState() => _PassCRegisterFormState();
}

class _PassCRegisterFormState extends State<PassCRegisterForm> {
  static final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  // Espejo de las reglas del backend; el servidor sigue siendo la autoridad.
  String? _validateEmail(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return widget.texts.requiredField;
    if (t.length > 254 || !_emailPattern.hasMatch(t)) {
      return widget.texts.invalidEmail;
    }
    return null;
  }

  String? _validatePassword(String? v) {
    final p = v ?? '';
    if (p.isEmpty) return widget.texts.requiredField;
    if (p.length < 12 || p.length > 128) return widget.texts.passwordLength;
    return null;
  }

  String? _validateConfirm(String? v) {
    if ((v ?? '').isEmpty) return widget.texts.requiredField;
    return v == _password.text ? null : widget.texts.passwordMismatch;
  }

  Future<void> _submit() async {
    if (_loading || !_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    RegisterResult result;
    try {
      result = await widget.handler.register(
        RegisterCredentials(
          email: _email.text.trim(),
          password: _password.text, // la contraseña nunca se recorta
        ),
      );
    } catch (_) {
      result = RegisterFailure(widget.texts.unexpectedError);
    }
    if (!mounted) return;

    switch (result) {
      case RegisterSuccess success:
        _password.clear();
        _confirm.clear();
        setState(() => _loading = false);
        widget.onSuccess?.call(success);
      case RegisterFailure(:final message):
        setState(() {
          _loading = false;
          _error = message;
        });
    }
  }

  Widget _eye(PassCRegisterTexts t) => IconButton(
    tooltip: _obscure ? t.showPasswordTooltip : t.hidePasswordTooltip,
    icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
    onPressed: () => setState(() => _obscure = !_obscure),
  );

  @override
  Widget build(BuildContext context) {
    final t = widget.texts;
    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LiquidTextField(
              controller: _email,
              label: t.emailLabel,
              enabled: !_loading,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              validator: _validateEmail,
            ),
            const SizedBox(height: 20),
            LiquidTextField(
              controller: _password,
              label: t.passwordLabel,
              enabled: !_loading,
              obscureText: _obscure,
              autofillHints: const [AutofillHints.newPassword],
              textInputAction: TextInputAction.next,
              validator: _validatePassword,
              suffix: _eye(t),
            ),
            const SizedBox(height: 20),
            LiquidTextField(
              controller: _confirm,
              label: t.confirmPasswordLabel,
              enabled: !_loading,
              obscureText: _obscure,
              autofillHints: const [AutofillHints.newPassword],
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: _validateConfirm,
            ),
            if (_error != null) ...[
              const SizedBox(height: 14),
              // Icono + texto: el error no depende solo del color.
              Semantics(
                liveRegion: true,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 18,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            // Margen para que el relieve del botón no quede recortado.
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 24, 8, 12),
              child: LiquidButton(
                filled: true,
                loading: _loading,
                onPressed: _submit,
                child: Text(t.submitLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}