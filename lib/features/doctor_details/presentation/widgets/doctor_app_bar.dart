import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/icon_tile.dart';

class DoctorAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: context.screenHeight * 0.44,
      backgroundColor: context.colorScheme.primary.withValues(alpha: 0.50),
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 60.h,
      leadingWidth: 60.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.w),
        child: Center(
          child: IconTile(
            icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20.w),
            padding: 12,
            backgroundColor: context.colorScheme.surface,
            onTap: context.pop,
          ),
        ),
      ),
      actions: [
        IconTile(
          icon: Icon(Icons.favorite_border_rounded, size: 20.w),
          padding: 12,
          backgroundColor: context.colorScheme.surface,
          onTap: () {},
        ),
        8.horizontalSpace,
        IconTile(
          icon: Icon(Icons.star_border_outlined, size: 20.w),
          padding: 12,
          backgroundColor: context.colorScheme.surface,
          onTap: () {},
        ),
        16.horizontalSpace,
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Image.asset(AppImages.doctor, fit: BoxFit.cover),
      ),
    );
  }
}
