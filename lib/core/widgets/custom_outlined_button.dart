import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/extensions.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? borderColor;
  final Widget? icon;
  final OutlinedBorder? outlinedBorder;
  final BorderSide? borderSide;
  final double? width;
  final double? height;
  final IconAlignment? iconAlignment;
  final EdgeInsets? padding;

  const new({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.borderColor,
    this.width,
    this.height,
    this.iconAlignment = IconAlignment.start,
    this.padding,
    this.outlinedBorder,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: context.theme.outlinedButtonTheme.style?.copyWith(
          shape: WidgetStatePropertyAll(outlinedBorder),
          side: WidgetStatePropertyAll(borderSide),
          padding: WidgetStatePropertyAll(padding),
        ),
        label: Text(context.tr(text)),
        icon: icon,
        iconAlignment: iconAlignment,
      ),
    );
  }
}
