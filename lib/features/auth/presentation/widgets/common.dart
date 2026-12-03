import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/extensions.dart';

class OrWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        const Expanded(child: Divider(thickness: 2)),
        Text(
          'Or',
          style: context.textTheme.labelLarge?.copyWith(
            color: context.colorScheme.outline,
          ),
        ),
        const Expanded(child: Divider(thickness: 2)),
      ],
    );
  }
}

class LogoNamed extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        Image.asset(
          AppIcons.logoWhite,
          scale: 6.5.w,
        ),
        Text(
          'CarePoint',
          style: context.textTheme.titleMedium,
        ),
      ],
    );
  }
}
