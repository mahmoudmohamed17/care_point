import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/extensions.dart';

class StatisticsInfo extends StatelessWidget {
  final int yearsExperience;
  final int patientsCount;
  final int recommendPercent;

  const new({
    super.key,
    required this.yearsExperience,
    required this.patientsCount,
    required this.recommendPercent,
  });

  @override
  Widget build(BuildContext context) {
    final List<({String value, String label})> items = [
      (value: '$yearsExperience', label: AppStrings.doctorsExperienceYears),
      (value: '$patientsCount', label: AppStrings.patientsTitle),
      (value: '$recommendPercent%', label: AppStrings.doctorProfileRecommend),
    ];

    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverToBoxAdapter(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.colorScheme.outlineVariant.withValues(alpha: 0.50),
            borderRadius: BorderRadius.circular(20.r),
          ),
          padding: const EdgeInsets.all(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i != 0)
                    VerticalDivider(
                      width: 16,
                      color: context.colorScheme.outline,
                    ),
                  Expanded(
                    child: _Info(
                      value: items[i].value,
                      label: items[i].label,
                    ),
                  ),
                ],
              ],
            ),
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
          context.tr(label),
          textAlign: TextAlign.center,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
