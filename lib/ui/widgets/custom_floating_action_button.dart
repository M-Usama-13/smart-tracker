import 'package:dosebuddy/resources/general_imports.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData? icon;
  final String? svgAsset; // provide only one: icon OR svgAsset
  final double size;
  final Color borderColor;
  final Color? iconColor;

  const CustomFloatingActionButton({
    super.key,
    required this.onPressed,
    this.icon,
    this.svgAsset,
    this.size = 50,
    this.borderColor = AppColors.primary,
    this.iconColor,
  }) : assert(
         icon != null || svgAsset != null,
         'Either icon or svgAsset must be provided',
       );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: FloatingActionButton(
        elevation: 2,
        backgroundColor: Colors.white,
        shape: CircleBorder(side: BorderSide(width: 3, color: borderColor)),
        onPressed: onPressed,
        child: icon != null
            ? Icon(icon, size: size * 0.6, color: iconColor ?? borderColor)
            : SvgPicture.asset(
                "assets/svgs/$svgAsset",
                height: size * 0.5,
                width: size * 0.5,
                colorFilter: ColorFilter.mode(
                  iconColor != null ? iconColor! : borderColor,
                  BlendMode.srcIn,
                ),
              ),
      ),
    );
  }
}
