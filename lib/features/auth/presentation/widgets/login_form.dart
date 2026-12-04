import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/cubits/app_flow_cubit.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_password_form_field.dart';
import '../../../../core/widgets/custom_text_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

class LoginForm extends StatefulWidget {
  const new({
    super.key,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _email = TextEditingController();
  late final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextFormField(
            controller: _email,
            label: AppStrings.authEmail,
            prefixIcon: const Icon(Icons.email_outlined),
            hint: AppStrings.authEmailHint,
            textInputAction: TextInputAction.next,
          ),
          CustomPasswordFormField(
            controller: _password,
            label: AppStrings.authPassword,
            hint: AppStrings.authPasswordHint,
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: CustomTextButton(
              onPressed: () {},
              text: AppStrings.authForgotPassword,
              fontColor: context.colorScheme.onPrimaryContainer,
            ),
          ),
          CustomElevatedButton(
            text: AppStrings.authLoginButton,
            onPressed: context.read<AppFlowCubit>().navigateToMainShell,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
