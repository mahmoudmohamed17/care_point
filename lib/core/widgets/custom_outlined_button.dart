import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/extensions.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? borderColor;
  final Widget? icon;
  final double borderRadius;
  final double width;
  final double height;
  final IconAlignment? iconAlignment;

  const CustomOutlinedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.borderRadius = 16,
    this.borderColor,
    this.width = 100,
    this.height = 56,
    this.iconAlignment = IconAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final Color sideColor = borderColor ?? context.colorScheme.primary;

    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: context.theme.outlinedButtonTheme.style?.copyWith(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius.r),
            ),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: sideColor)),
        ),
        label: Text(context.tr(text)),
        icon: icon,
        iconAlignment: iconAlignment,
      ),
    );
  }
}
