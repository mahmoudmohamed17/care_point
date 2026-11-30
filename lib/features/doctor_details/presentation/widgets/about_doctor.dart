import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/extensions.dart';

class AboutDoctor extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Text(
              context.tr(AppStrings.doctorProfileAbout),
              style: context.textTheme.titleMedium,
            ),
            Text(
              'Lorem ipusem cohor name. Lorem ipusem cohor name. Lorem ipusem cohor name. Lorem ipusem cohor name.',
              style: context.textTheme.titleSmall?.copyWith(
                color: context.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
