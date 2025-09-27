import 'package:dosebuddy/resources/general_imports.dart';

class WifiCredentialsView extends StatefulWidget {
  const WifiCredentialsView({super.key});

  @override
  State<WifiCredentialsView> createState() => WifiCredentialsViewState();
}

class WifiCredentialsViewState extends State<WifiCredentialsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Update Wifi Credentials"),
      body: Padding(
        padding: screenPadding(context),
        child: Column(
          children: [
            space(1),
            CustomInputField(hintText: "SSID", inputType: TextInputType.text),
            space(1),
            CustomInputField(
              hintText: "Password",
              inputType: TextInputType.visiblePassword,
            ),
            space(1),
            CustomButton(
              text: "Save",
              onPressed: () {
                // Save the WiFi credentials
              },
            ),
          ],
        ),
      ),
    );
  }
}
