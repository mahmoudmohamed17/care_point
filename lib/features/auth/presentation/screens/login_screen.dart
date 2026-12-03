import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/widgets/custom_outlined_button.dart';
import '../widgets/auth_switch_prompt.dart';
import '../widgets/common.dart';
import '../widgets/hint_labels.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                const Align(child: LogoNamed()),
                2.verticalSpace,
                const HintLables(
                  title: AppStrings.authLoginTitle,
                  subTitle: AppStrings.authLoginSubtitle,
                ),
                const LoginForm(),
                const OrWidget(),
                CustomOutlinedButton(
                  onPressed: () {},
                  text: AppStrings.authContinueWithGoogle,
                  icon: Image.asset(
                    AppIcons.google,
                    height: 20.h,
                  ),
                  width: double.infinity,
                ),
                AuthSwitchPrompt(
                  onPressed: () => context.push(AppRoutes.signup),
                  message: AppStrings.authNoAccount,
                  actionText: AppStrings.authRegisterButton,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
