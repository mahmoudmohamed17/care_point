import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/extensions.dart';

class StatisticsInfo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverToBoxAdapter(
        child: Container(
          height: 70.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(20.r),
          ),
          padding: const EdgeInsets.all(16),
          alignment: Alignment.center,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemBuilder: (_, _) => const _Info(
              value: '12',
              label: 'Recommended',
            ),
            separatorBuilder: (_, _) => VerticalDivider(
              width: 16,
              color: context.colorScheme.outline,
            ),
            itemCount: 3,
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String value;
  final String label;

  const new({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Text(
          value,
          style: context.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
