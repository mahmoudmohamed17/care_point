import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/utils/extensions.dart';

class HintLables extends StatelessWidget {
  final String title, subTitle;

  const new({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          context.tr(title),
          style: context.textTheme.headlineMedium,
        ),

        Text(
          context.tr(subTitle),
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
