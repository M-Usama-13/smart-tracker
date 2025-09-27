import 'package:dosebuddy/resources/general_imports.dart';

class CustomRoundedLabel extends StatelessWidget {
  String labelText;
  Color color;
  bool showBorder;
  double sizeMultiple;
  CustomRoundedLabel({
    super.key,
    required this.labelText,
    this.color = AppColors.accent,
    this.showBorder = false,
    this.sizeMultiple = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withValues(alpha: 0.5),
      shape: StadiumBorder(
        side: showBorder ? BorderSide(color: color) : BorderSide.none,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 3 * sizeMultiple,
          horizontal: 6 * sizeMultiple,
        ),
        child: CustomTextWidget(
          text: labelText,
          fontSize: AppFonts.xMini * sizeMultiple,
          fontWeight: FontWeight.bold,
          font: "",
        ),
      ),
    );
  }
}
