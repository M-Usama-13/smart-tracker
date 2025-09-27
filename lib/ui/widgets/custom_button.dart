import 'package:dosebuddy/resources/general_imports.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final bool isLoading;
  Color? bgColor;
  Color? txtColor;
  Widget? prefixWidget;
  double elevation;
  double fontSize;
  bool outline;

  EdgeInsets padding;
  CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.bgColor,
    this.prefixWidget,
    this.elevation = 0,
    this.fontSize = AppFonts.small,
    this.txtColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 0),
    this.outline = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = outline
        ? Colors.transparent
        : bgColor ??
              (darkModeOn(context)
                  ? AppColors.darkCard
                  : AppColors.primary.withValues(alpha: 0.8));

    Color textColor = txtColor ?? AppColors.white.withValues(alpha: 1);
    return Padding(
      padding: padding,
      child: FilledButton(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(
            isMobile(context)
                ? Size(getWidth(context), 45)
                : Size(getWidth(context), 45),
          ),
          maximumSize: WidgetStateProperty.all(
            isMobile(context)
                ? Size(getWidth(context), 45)
                : Size(getWidth(context), 45),
          ),
          elevation: WidgetStateProperty.all(elevation),
          alignment: Alignment.center,
          padding: WidgetStateProperty.all(
            const EdgeInsets.only(right: 0, left: 0, top: 10, bottom: 10),
          ),
          backgroundColor: WidgetStateProperty.all(backgroundColor),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              side: outline ? BorderSide(width: 1) : BorderSide.none,
            ),
          ),
        ),
        onPressed: isLoading == true
            ? () {
                AppUtils.showToast("Already in progress");
              }
            : onPressed,
        child: !isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefixWidget != null) prefixWidget!,
                  if (prefixWidget != null) const SizedBox(width: 8),
                  CustomTextWidget(
                    text: text,
                    fontWeight: FontWeight.bold,
                    fontSize: fontSize,
                    color: textColor,
                    font: AppFonts.primaryFont,
                  ),
                ],
              )
            : CircularProgressIndicator(color: textColor, strokeWidth: 4),
      ),
    );
  }
}
