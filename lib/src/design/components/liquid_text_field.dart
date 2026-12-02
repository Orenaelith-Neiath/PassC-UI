import 'package:material_ui/material_ui.dart';

import '../depth.dart';
import '../geometry.dart';
import '../surface.dart';
import '../theme.dart';

/// Campo de texto hundido en la superficie. Funciona dentro de un [Form]:
/// el [validator] muestra su mensaje en el propio campo.
class LiquidTextField extends StatefulWidget {
  const LiquidTextField({
    required this.controller,
    required this.label,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.validator,
    this.onFieldSubmitted,
    this.suffix,
    this.minLines,
    this.maxLines = 1,
    super.key,


  });

  final TextEditingController controller;
  final String label;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final int? minLines;
  final int? maxLines;

  /// Widget al final del campo (ej. el ojo de mostrar contraseña).
  final Widget? suffix;

  @override
  State<LiquidTextField> createState() => _LiquidTextFieldState();
}

class _LiquidTextFieldState extends State<LiquidTextField> {
  final _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) setState(() => _focused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.liquid;
    final depth = !widget.enabled
        ? LiquidDepth.insetDisabled
        : _focused
        ? LiquidDepth.insetFocus
        : LiquidDepth.inset;

    return LiquidSurface(
      depth: depth,
      radius: LiquidGeometry.radiusM,
      outlined: _focused, // el foco no depende solo del relieve
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focusNode,
        enabled: widget.enabled,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        autofillHints: widget.autofillHints,
        validator: widget.validator,
        onFieldSubmitted: widget.onFieldSubmitted,
        cursorColor: p.ink,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: widget.enabled ? p.ink : p.inkMuted,
        ),
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: TextStyle(color: p.inkMuted),
          floatingLabelStyle: TextStyle(color: p.ink),
          errorStyle: TextStyle(color: p.ink, fontWeight: FontWeight.w600),
          errorMaxLines: 2,
          suffixIcon: widget.suffix,
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          alignLabelWithHint: (widget.maxLines ?? 2) > 1,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        ),
      ),
    );
  }
}