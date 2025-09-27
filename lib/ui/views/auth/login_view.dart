import 'package:dosebuddy/resources/general_imports.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController deviceIdController = TextEditingController();
  final TextEditingController passcodeController = TextEditingController();

  @override
  void dispose() {
    deviceIdController.dispose();
    passcodeController.dispose();
    super.dispose();
  }
  Future<void> loginDeviceID(BuildContext context) async {
    final deviceId = deviceIdController.text.trim();
    final passcode = passcodeController.text.trim();

    final authProvider = context.read<RTDBAppAuthProvider>();
    print("device Id: $deviceId, passcode: $passcode");
    final success = await authProvider.login(deviceId, passcode);
    if (success) {
      Get.offAll(() => const HomeView());
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<RTDBAppAuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: screenPadding(context),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(AppBranding.logo, width: Get.width),
                ),
              ),

              Expanded(
                child: Column(
                  children: [
                    CustomInputField(hintText: "Device ID", inputController: deviceIdController,),
                    space(1),
                    CustomInputField(hintText: "Passcode", inputController: passcodeController, obsecure: true,),
                    space(1),
                    CustomButton(
                      text: "Login",
                      onPressed: () => loginDeviceID(context),
                    ),
                    CustomButton(
                      text: "QR",
                      onPressed: () {
                        Get.to(QRScannerScreen());
                      },
                      prefixWidget: Icon(Icons.qr_code),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
