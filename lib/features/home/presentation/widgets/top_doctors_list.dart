import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/doctor_tile.dart';

class TopDoctorsList extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr(AppStrings.homeTopDoctors),
              style: context.textTheme.titleMedium,
            ),
            GestureDetector(
              onTap: () {
                // TODO: View all specialties
              },
              child: Text(
                context.tr(AppStrings.commonSeeAll),
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        Column(
          spacing: 10,
          children: List.generate(3, (_) => const DoctorTile()),
        ),
      ],
    );
  }
}
