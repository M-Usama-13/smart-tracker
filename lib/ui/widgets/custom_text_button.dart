import 'package:dosebuddy/resources/general_imports.dart';

class CustomTextButton extends StatelessWidget {
  String title;
  Function()? onPressed;
  CustomTextButton({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: CustomTextWidget(text: title, color: AppColors.primary),
    );
  }
}
