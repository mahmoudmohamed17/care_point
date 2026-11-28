import 'package:material_ui/material_ui.dart';

class LabelIcon extends StatelessWidget {
  final Widget icon;
  final String label;
  final TextStyle? labelStyle;

  const new({
    super.key,
    required this.icon,
    required this.label,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        icon,
        Text(label, style: labelStyle),
      ],
    );
  }
}
