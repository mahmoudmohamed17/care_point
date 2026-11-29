import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/label_icon.dart';

class OverviewInfo extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverToBoxAdapter(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                LabelIcon(
                  icon: Icon(
                    Icons.verified_rounded,
                    color: context.colorScheme.primary,
                    size: 18.w,
                  ),
                  label: 'Verified Doctor',
                  labelStyle: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Dr. Mohamed Ahmed',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Caridology',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colorScheme.outline,
                  ),
                ),
              ],
            ),
            Badge(
              backgroundColor: const Color(0xffFFF7E5),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [
                  FaIcon(
                    FontAwesomeIcons.solidStar,
                    size: 14.w,
                    color: Colors.deepOrange,
                  ),
                  Text(
                    '4.9',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
