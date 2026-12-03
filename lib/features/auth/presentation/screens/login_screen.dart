import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubits/app_flow_cubit.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/custom_elevated_button.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 24,
          children: [
            CustomElevatedButton(
              text: 'Home',
              onPressed: context.read<AppFlowCubit>().completeLogin,
            ),
            CustomElevatedButton(
              text: 'Signup',
              onPressed: () => context.push(AppRoutes.signup),
            ),
          ],
        ),
      ),
    );
  }
}
