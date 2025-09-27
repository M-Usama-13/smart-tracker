import 'package:dosebuddy/resources/general_imports.dart';

class CustomNetworkImage extends StatelessWidget {
  final String? url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color errorColor;
  final double borderRadius;

  const CustomNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.errorColor = AppColors.white,
    this.fit = BoxFit.cover,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: AppColors.black,
      ),
      child: CachedNetworkImage(
        imageUrl: url ?? "",
        fit: fit,
        width: width,
        height: height,
        placeholder: (context, url) => Center(
          child: CustomTextWidget(
            text: "...",
            fontSize: 8,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        errorWidget: (context, url, error) => SizedBox(
          width: width,
          height: height,
          child: Icon(
            Icons.image_not_supported_rounded,
            color: errorColor.withOpacity(0.5),
          ),
        ),
      ),
    );
  }
}
