import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/extensions.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Widget? icon;
  final Color? fontColor;
  final double? width;
  final double? height;
  final IconAlignment? iconAlignment;
  final EdgeInsets? padding;

  const new({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.fontColor,
    this.width,
    this.height,
    this.iconAlignment = IconAlignment.start,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton.icon(
        style: context.theme.textButtonTheme.style?.copyWith(
          foregroundColor: WidgetStatePropertyAll(fontColor),
          padding: WidgetStatePropertyAll(padding),
        ),
        onPressed: onPressed,
        label: Text(context.tr(text)),
        icon: icon,
        iconAlignment: iconAlignment,
      ),
    );
  }
}
