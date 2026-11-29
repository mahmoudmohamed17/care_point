import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/doctor_app_bar.dart';
import 'widgets/overview_info.dart';

class DoctorDetailsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const DoctorAppBar(),
          const OverviewInfo(),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 800.h,
            ),
          ),
        ],
      ),
    );
  }
}
