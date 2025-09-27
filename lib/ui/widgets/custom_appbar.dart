import 'package:dosebuddy/resources/general_imports.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final void Function()? onBack;
  final List<Widget> actions;
  final bool implyLeading;
  final PreferredSizeWidget? bottom;
  bool centerTitle;
  double elevation;
  Widget? leading;
  bool divider;

  CustomAppBar({
    required this.title,
    this.onBack,
    this.actions = const [],
    this.implyLeading = true,
    this.bottom,
    this.centerTitle = false,
    this.elevation = 0,
    this.divider = false,
    this.leading,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          automaticallyImplyLeading: false,
          elevation: isMobile(context) ? elevation : 1,
          title: CustomTextWidget(
            text: title,
            // opacity: 0.5,
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),

          leading: leading,
          bottom: bottom,
          actions: actions,
          centerTitle: centerTitle,
        ),
        if (divider) Divider(height: 0.5, thickness: 0.5),
      ],
    );
  }

  @override
  Size get preferredSize {
    double bottomHeight = bottom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(45 + bottomHeight + 0.5);
  }
}
