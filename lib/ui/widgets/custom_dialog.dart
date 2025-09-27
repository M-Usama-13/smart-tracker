import 'package:dosebuddy/resources/general_imports.dart';

class CustomDialog extends StatelessWidget {
  final Widget child;
  final String? title;
  final bool barrierDismissible;
  final Color? backgroundColor;
  final double elevation;
  final ShapeBorder? shape;
  final Clip clipBehavior;
  final Color? barrierColor;
  final RouteSettings? routeSettings;
  final Function()? onClose;

  const CustomDialog({
    super.key,
    required this.child,
    this.title,
    this.barrierDismissible = true,
    this.backgroundColor,
    this.elevation = 24.0,
    this.shape,
    this.clipBehavior = Clip.none,
    this.barrierColor,
    this.routeSettings,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor:
          backgroundColor ?? Theme.of(context).dialogBackgroundColor,
      elevation: elevation,
      shape:
          shape ??
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: clipBehavior,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: Get.width * 0.8,
          maxWidth: Get.height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CustomTextWidget(
                    text: title!,
                    fontWeight: FontWeight.bold,
                    fontSize: AppFonts.large,
                  ),
                ),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper to show the custom dialog easily
Future<T?> showCustomDialog<T>(
  BuildContext context, {
  required Widget child,
  String? title,
  bool barrierDismissible = true,
  Color? backgroundColor,
  double elevation = 24.0,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  Color? barrierColor,
  RouteSettings? routeSettings,
  Function()? onClose,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierColor: barrierColor,
    useRootNavigator: true,
    routeSettings: routeSettings,
    builder: (context) {
      return CustomDialog(
        title: title,
        barrierDismissible: barrierDismissible,
        backgroundColor: backgroundColor,
        elevation: elevation,
        shape: shape,
        clipBehavior: clipBehavior,
        barrierColor: barrierColor,
        routeSettings: routeSettings,
        onClose: onClose,
        child: child,
      );
    },
  ).then((value) {
    onClose?.call();
    return value;
  });
}
