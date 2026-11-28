import 'package:material_ui/material_ui.dart';

import '../contract/login_credentials.dart';
import '../contract/login_handler.dart';
import '../contract/login_result.dart';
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
            TextFormField(
              controller: _email,
              enabled: !_loading,
              decoration: InputDecoration(labelText: t.emailLabel),
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              validator: _required,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              enabled: !_loading,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: t.passwordLabel,
                suffixIcon: IconButton(
                  tooltip: _obscure ? t.showPasswordTooltip : t.hidePasswordTooltip,
                  icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: (v) => (v == null || v.isEmpty) ? t.requiredField : null,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : Text(t.submitLabel),
            ),
          ],
        ),
      ),
    );
  }
}