import 'package:dosebuddy/resources/general_imports.dart';

class CustomSVGPicture extends StatelessWidget {
  CustomSVGPicture({
    super.key,
    required this.svgName,
    this.selected = false,
    this.color,
    this.opacity = 0.5,
    this.size = 20,
    this.applyColor = true,
  });

  final String svgName;
  final bool selected;
  final Color? color;
  double opacity;
  double? size;
  bool applyColor;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      "assets/svgs/$svgName",
      colorFilter: applyColor
          ? ColorFilter.mode(
              selected
                  ? AppColors.primary
                  : color ??
                        Theme.of(
                          context,
                        ).iconTheme.color!.withValues(alpha: opacity),
              BlendMode.srcIn,
            )
          : null,
      height: size,
    );
  }
}
