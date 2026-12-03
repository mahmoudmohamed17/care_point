import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/custom_elevated_button.dart';

class SignupScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomElevatedButton(
          text: 'Login',
          onPressed: context.pop,
        ),
      ),
    );
  }
}
