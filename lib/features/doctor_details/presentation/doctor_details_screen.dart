import 'package:material_ui/material_ui.dart';

import '../../../core/utils/app_strings.dart';
import '../../../core/utils/extensions.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import 'widgets/about_doctor.dart';
import 'widgets/clinic_address_and_fees.dart';
import 'widgets/doctor_app_bar.dart';
import 'widgets/overview_info.dart';
import 'widgets/statistics_info.dart';

class DoctorDetailsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Expanded(
            child: CustomScrollView(
              slivers: [
                DoctorAppBar(),
                OverviewInfo(),
                StatisticsInfo(
                  patientsCount: 45,
                  yearsExperience: 12,
                  recommendPercent: 98,
                ),
                AboutDoctor(),
                ClinicAddressAndFees(),
              ],
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: CustomElevatedButton(
                  text: AppStrings.doctorProfileBookAppointment,
                  width: double.infinity,
                  height: 56,
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
