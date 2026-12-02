import 'package:material_ui/material_ui.dart';

import '../depth.dart';
import '../motion.dart';
import '../surface.dart';
import '../theme.dart';

/// Interruptor: pista hundida y perilla en relieve que se desliza.
class LiquidSwitch extends StatefulWidget {
  const LiquidSwitch({
    required this.value,
    required this.onChanged,
    required this.label,
    this.offIcon,
    this.onIcon,
    super.key,
  });

  final bool value;

  /// Null lo desactiva.
  final ValueChanged<bool>? onChanged;

  /// Texto para lectores de pantalla.
  final String label;

  /// Iconos de la perilla según el estado.
  final IconData? offIcon;
  final IconData? onIcon;

  @override
  State<LiquidSwitch> createState() => _LiquidSwitchState();
}

class _LiquidSwitchState extends State<LiquidSwitch> {
  static const _width = 68.0;
  static const _height = 36.0;
  static const _inset = 4.0;
  static const _knob = _height - _inset * 2;

  bool _focus = false;

  bool get _enabled => widget.onChanged != null;

  void _toggle() => widget.onChanged?.call(!widget.value);

  @override
  Widget build(BuildContext context) {
    final p = context.liquid;
    final icon = widget.value ? widget.onIcon : widget.offIcon;

    return Semantics(
      toggled: widget.value,
      enabled: _enabled,
      label: widget.label,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              _toggle();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _enabled ? _toggle : null,
          child: SizedBox(
            width: _width,
            height: _height,
            child: LiquidSurface(
              depth: _enabled ? LiquidDepth.inset : LiquidDepth.insetDisabled,
              radius: _height / 2,
              outlined: _focus,
              child: AnimatedAlign(
                alignment: widget.value
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                duration: LiquidMotion.of(context, LiquidMotion.enter),
                curve: LiquidMotion.settle,
                child: Padding(
                  padding: const EdgeInsets.all(_inset),
                  child: SizedBox(
                    width: _knob,
                    height: _knob,
                    child: LiquidSurface(
                      depth: LiquidDepth.knob,
                      radius: _knob / 2,
                      child: Center(
                        child: icon == null
                            ? const SizedBox.shrink()
                            : Icon(icon, size: 16, color: p.ink),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}