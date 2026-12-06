import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../../../../core/cubits/app_flow_cubit.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_password_form_field.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/phone_number_input.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _name = TextEditingController();
  late final TextEditingController _email = TextEditingController();
  late final PhoneController _phone = PhoneController(
    initialValue: const PhoneNumber(isoCode: IsoCode.EG, nsn: ''),
  );
  late final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _name.dispose();
    _password.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextFormField(
            controller: _name,
            label: AppStrings.authFullName,
            prefixIcon: const Icon(Icons.person_outline),
            hint: AppStrings.authFullNameHint,
            textInputAction: TextInputAction.next,
            validator: (value) => Validators.validateName(value)?.tr(),
          ),
          PhoneNumberInput(controller: _phone),
          CustomTextFormField(
            controller: _email,
            label: AppStrings.authEmail,
            prefixIcon: const Icon(Icons.email_outlined),
            hint: AppStrings.authEmailHint,
            textInputAction: TextInputAction.next,
            validator: (value) => Validators.validateEmail(value)?.tr(),
          ),
          CustomPasswordFormField(
            controller: _password,
            label: AppStrings.authPassword,
            hint: AppStrings.authPasswordHint,
            validator: (value) => Validators.validatePassword(value)?.tr(),
          ),
          12.verticalSpace,
          CustomElevatedButton(
            text: AppStrings.authRegisterButton,
            onPressed: context.read<AppFlowCubit>().navigateToAuth,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
