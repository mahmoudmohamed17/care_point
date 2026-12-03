import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/custom_text_button.dart';

class AuthSwitchPrompt extends StatelessWidget {
  final String message, actionText;
  final VoidCallback onPressed;

  const new({
    super.key,
    required this.message,
    required this.actionText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          context.tr(message),
          style: context.textTheme.labelLarge,
        ),
        CustomTextButton(
          onPressed: onPressed,
          text: actionText,
          fontColor: context.colorScheme.onPrimaryContainer,
        ),
      ],
    );
  }
}
