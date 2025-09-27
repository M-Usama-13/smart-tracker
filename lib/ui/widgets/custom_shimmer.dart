import 'package:dosebuddy/resources/general_imports.dart';

class CustomShimmer extends StatelessWidget {
  Widget child;
  CustomShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white,
      highlightColor: Colors.grey.withValues(alpha: 0.5),
      child: child,
    );
  }
}
