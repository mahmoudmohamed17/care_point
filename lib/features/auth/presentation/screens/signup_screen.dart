import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/widgets/custom_outlined_button.dart';
import '../widgets/auth_switch_prompt.dart';
import '../widgets/hint_labels.dart';
import '../widgets/signup_form.dart';

class SignupScreen extends StatelessWidget {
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
                const HintLables(
                  title: AppStrings.authRegisterTitle,
                  subTitle: AppStrings.authRegisterSubtitle,
                ),
                const SignupForm(),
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
                  onPressed: context.pop,
                  message: AppStrings.authHaveAccount,
                  actionText: AppStrings.authLoginButton,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
