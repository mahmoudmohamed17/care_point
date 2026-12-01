import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/icon_tile.dart';

class ClinicAddressAndFees extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverToBoxAdapter(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            _Tile(
              onTap: () {},
              icon: FaIcon(
                FontAwesomeIcons.locationDot,
                color: context.colorScheme.outline,
              ),
              title: AppStrings.doctorProfileClinicAddress,
              subTitle: 'CarePoint Clinic, New Cairo',
            ),
            _Tile(
              icon: FaIcon(
                FontAwesomeIcons.creditCard,
                color: context.colorScheme.outline,
              ),
              title: AppStrings.doctorProfileConsultationFee,
              subTitle: '650 LE',
              showTrailing: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final Widget icon;
  final String title, subTitle;
  final VoidCallback? onTap;
  final bool showTrailing;

  const new({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    this.showTrailing = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: IconTile(
        icon: icon,
        backgroundColor: context.colorScheme.outlineVariant.withValues(alpha: 0.50),
        animate: false,
      ),
      title: Text(
        context.tr(title),
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.outline,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subTitle,
        style: context.textTheme.labelLarge,
      ),
      trailing: showTrailing ? Icon(Icons.arrow_forward_ios_rounded, size: 18.w) : null,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: context.colorScheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      contentPadding: EdgeInsets.all(12.h),
    );
  }
}
