import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../routing/app_routes.dart';
import '../utils/app_assets.dart';
import '../utils/app_strings.dart';
import '../utils/extensions.dart';
import 'icon_tile.dart';
import 'label_icon.dart';

class DoctorTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.doctorDetails),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  AppImages.doctor,
                  height: 86.h,
                  width: 86.w,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(
                      'Dr. Ahmed Alaa',
                      style: context.textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      context.tr(AppStrings.homeSpecialtyCardiology),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.outline,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    LabelIcon(
                      icon: FaIcon(
                        FontAwesomeIcons.solidStar,
                        color: Colors.orange,
                        size: 14.sp,
                      ),
                      label: '4.9',
                      labelStyle: context.textTheme.labelSmall?.copyWith(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconTile(
                icon: FaIcon(
                  FontAwesomeIcons.chevronRight,
                  size: 14.sp,
                  color: context.colorScheme.outline,
                ),
                backgroundColor: context.colorScheme.surface,
                padding: 14,
                radius: 12,
                animate: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
