import 'package:dosebuddy/resources/general_imports.dart';

class CustomConfirmationDialog extends StatelessWidget {
  final VoidCallback onYes;
  final String title;

  const CustomConfirmationDialog({
    super.key,
    required this.onYes,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: CustomTextWidget(text: title, maxLines: 4),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: CustomTextWidget(
            text: "No",
            fontWeight: FontWeight.bold,
            color: AppColors.red,
            normalText: true,
            fontSize: 14,
          ),
        ),
        TextButton(
          onPressed: () {
            onYes();
            Get.back();
          },
          child: CustomTextWidget(
            text: "Yes",
            fontWeight: FontWeight.bold,
            color: AppColors.green,
            normalText: true,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

/// ✅ Helper function to show the dialog directly
Future<void> showCustomConfirmationDialog(
  BuildContext context, {
  required String title,
  required VoidCallback onYes,
}) {
  return showDialog(
    context: context,
    builder: (context) => CustomConfirmationDialog(title: title, onYes: onYes),
  );
}
