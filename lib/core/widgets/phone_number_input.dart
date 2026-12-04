import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../utils/app_strings.dart';
import '../utils/extensions.dart';

class PhoneNumberInput extends StatelessWidget {
  final PhoneController controller;

  const PhoneNumberInput({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 12.h,
      children: [
        Text(context.tr(AppStrings.authPhone), style: context.textTheme.titleMedium),
        PhoneFormField(
          controller: controller,
          countrySelectorNavigator: const CountrySelectorNavigator.dialog(),
          validator: PhoneValidator.required(context),
          initialValue: const PhoneNumber(
            isoCode: IsoCode.EG,
            nsn: '+20 10XXXXXXXX',
          ),
          decoration: InputDecoration(
            hintText: context.tr(AppStrings.authPhoneHint),
          ),
          countryButtonStyle: const CountryButtonStyle(flagSize: 16),
        ),
      ],
    );
  }
}
