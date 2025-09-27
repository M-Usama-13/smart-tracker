import 'package:dosebuddy/resources/general_imports.dart';

class ConnectionView extends StatefulWidget {
  const ConnectionView({super.key});

  @override
  State<ConnectionView> createState() => _ConnectionViewState();
}

class _ConnectionViewState extends State<ConnectionView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.back();
      Get.to(() => const WifiCredentialsView());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: buildSearchingAnimation());
  }

  Center buildSearchingAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomTextWidget(
            text: "Searching for Your Device...",
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontSize: AppFonts.medium,
          ),
          space(1),
          CustomTextWidget(
            text: "Kindly Connect to your Device in WiFi Mode",
            fontWeight: FontWeight.bold,
            fontSize: AppFonts.mini,
            color: AppColors.primary,
          ),
          spaceH(8),
          LottieBuilder.asset(
            AppGraphics.rippleAnimation,
            width: Get.width * 0.8,
          ),
          space(8),
        ],
      ),
    );
  }
}
