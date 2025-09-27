import 'package:dosebuddy/resources/general_imports.dart';

class CircleImageWidget extends StatelessWidget {
  String url;
  double size;
  Color color;
  bool border;
  CircleImageWidget({
    super.key,
    required this.url,
    this.size = 70,
    this.color = AppColors.white,
    this.border = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          width: border
              ? size < 35
                    ? 1
                    : 2
              : 0,
          color: color,
        ),
      ),
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // image: DecorationImage(
          //   image: NetworkImage(url),
          // ),
        ),
        child: CustomNetworkImage(url: url),
      ),
    );
  }
}
