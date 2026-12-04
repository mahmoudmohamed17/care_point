import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/cubits/app_flow_cubit.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/widgets/custom_text_field.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/specialties_list.dart';
import 'widgets/top_doctors_list.dart';
import 'widgets/upcoming_appointments.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12.0),
          children: [
            GestureDetector(
              onTap: context.read<AppFlowCubit>().navigateToAuth,
              child: const HomeAppBar(),
            ),
            24.verticalSpace,
            CustomTextField(
              hint: AppStrings.homeSearchHint,
              prefixIcon: SvgPicture.asset(
                AppIcons.searchLight,
                height: 20.h,
                width: 20.w,
              ),
            ),
            24.verticalSpace,
            const SpecialtiesList(),
            24.verticalSpace,
            const UpcomingAppointments(),
            24.verticalSpace,
            const TopDoctorsList(),
          ],
        ),
      ),
    );
  }
}
