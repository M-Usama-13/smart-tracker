import 'package:dosebuddy/resources/general_imports.dart';

class CustomCircularProgess extends StatelessWidget {
  const CustomCircularProgess({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage(AppBranding.logo)),
        ),
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation(AppColors.primary),
        ),
      ),
    );
  }
}

class CustomLinearProgess extends StatelessWidget {
  const CustomLinearProgess({super.key});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.white.withValues(alpha: 0.5),
    );
  }
}
