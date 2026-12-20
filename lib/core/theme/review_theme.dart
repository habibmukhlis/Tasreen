import 'package:flutter/material.dart';

class ReviewColors {
  static const primary = Color(0xFF538900);
  static const onPrimary = Color(0xFF0F0F0F);
  static const primarySoft = Color(0xFFD7F3C2);
  static const onPrimarySoft = Color(0xFF1A260E);
  static const inverse = Color(0xFF1C3400);

  static const secondary = Color(0xFF8DAEFF);
  static const onSecondary = Color(0xFF1A260E);
  static const tertiary = Color(0xFFCC8400);
  static const onTertiary = Color(0xFF1A260E);

  static const background = Color(0xFFF2F9ED);
  static const surface = Color(0xFFFDFFFB);
  static const surface2 = Color(0xFFE7F2DF);

  static const ink = Color(0xFF1A260E);
  static const ink2 = Color(0xFF586251);
  static const line = Color(0xFFD8E0D1);

  static const success = Color(0xFF217B44);
  static const warning = Color(0xFFAB6C00);
  static const onWarning = Color(0xFF0D0D0D);
  static const danger = Color(0xFFBE423F);
}

enum TactileButtonVariant { primary, secondary, danger }

class TactileButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final TactileButtonVariant variant;
  final bool expand;
  final EdgeInsetsGeometry padding;

  const TactileButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = TactileButtonVariant.primary,
    this.expand = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  });

  @override
  State<TactileButton> createState() => _TactileButtonState();
}

class _TactileButtonState extends State<TactileButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;

    final (bg, fg, borderBottom, sideBorder) = switch (widget.variant) {
      TactileButtonVariant.primary => (
          enabled ? ReviewColors.primary : ReviewColors.surface2,
          enabled ? ReviewColors.onPrimary : ReviewColors.ink2,
          enabled ? ReviewColors.inverse : ReviewColors.line,
          Colors.transparent,
        ),
      TactileButtonVariant.secondary => (
          ReviewColors.surface,
          ReviewColors.ink,
          ReviewColors.line,
          ReviewColors.line,
        ),
      TactileButtonVariant.danger => (
          ReviewColors.danger,
          Colors.white,
          const Color(0xFF8A2B29),
          Colors.transparent,
        ),
    };

    final button = GestureDetector(
      onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: enabled
          ? (_) {
              setState(() => _pressed = false);
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border(
            top: BorderSide(color: sideBorder, width: 1),
            left: BorderSide(color: sideBorder, width: 1),
            right: BorderSide(color: sideBorder, width: 1),
            bottom: BorderSide(color: borderBottom, width: _pressed ? 2 : 4),
          ),
        ),
        child: Text(
          widget.label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ),
    );

    return widget.expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
