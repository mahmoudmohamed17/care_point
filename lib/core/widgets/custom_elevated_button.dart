import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/extensions.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Widget? icon;
  final OutlinedBorder? outlinedBorder;
  final double? width;
  final double? height;
  final IconAlignment? iconAlignment;
  final Color? backgroundColor;
  final EdgeInsets? padding;

  const new({
    super.key,
    required this.text,
    this.onPressed,
    this.outlinedBorder,
    this.icon,
    this.width,
    this.height,
    this.iconAlignment = IconAlignment.start,
    this.backgroundColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: context.theme.elevatedButtonTheme.style?.copyWith(
          shape: WidgetStatePropertyAll(outlinedBorder),
          backgroundColor: WidgetStatePropertyAll(backgroundColor),
          padding: WidgetStatePropertyAll(padding),
        ),
        label: Text(context.tr(text)),
        icon: icon,
        iconAlignment: iconAlignment,
      ),
    );
  }
}
