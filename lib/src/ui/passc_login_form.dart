import 'package:material_ui/material_ui.dart';

import '../contract/login_credentials.dart';
import '../contract/login_handler.dart';
import '../contract/login_result.dart';
import '../design/components/liquid_button.dart';
import '../design/components/liquid_text_field.dart';
import 'passc_login_texts.dart';

class PassCLoginForm extends StatefulWidget {
  const PassCLoginForm({
    required this.handler,
    this.onSuccess,
    this.texts = const PassCLoginTexts(),
    super.key,
  });

  /// Quien decide adónde se envían las credenciales.
  final LoginHandler handler;

  /// Se llama cuando el handler devuelve [LoginSuccess], con su respuesta.
  final void Function(LoginSuccess result)? onSuccess;
  final PassCLoginTexts texts;

  @override
  State<PassCLoginForm> createState() => _PassCLoginFormState();
}

class _PassCLoginFormState extends State<PassCLoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? widget.texts.requiredField : null;

  Future<void> _submit() async {
    if (_loading || !_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    LoginResult result;
    try {
      result = await widget.handler.login(
        LoginCredentials(
          email: _email.text.trim(),
          password: _password.text, // la contraseña nunca se recorta
        ),
      );
    } catch (_) {
      result = LoginFailure(widget.texts.unexpectedError);
    }
    if (!mounted) return;

    switch (result) {
      case LoginSuccess success:
        _password.clear();
        setState(() => _loading = false);
        widget.onSuccess?.call(success);
      case LoginFailure(:final message):
        setState(() {
          _loading = false;
          _error = message;
        });
    }
  }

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
              validator: _required,
            ),
            const SizedBox(height: 20),
            LiquidTextField(
              controller: _password,
              label: t.passwordLabel,
              enabled: !_loading,
              obscureText: _obscure,
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: (v) => (v == null || v.isEmpty) ? t.requiredField : null,
              suffix: IconButton(
                tooltip: _obscure ? t.showPasswordTooltip : t.hidePasswordTooltip,
                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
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