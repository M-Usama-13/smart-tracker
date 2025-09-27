import 'package:dosebuddy/resources/general_imports.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Your Menu",
        actions: [
          CustomIconButton(onTap: () {}, svgName: AppGraphics.notificationSvg),
          space(2),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: screenPadding(context),
          child: Column(
            children: [
              space(2),
              CustomCardTile(
                title: "Theme",
                suffix: Icon(Icons.color_lens),
                titleFontWeight: FontWeight.bold,
                onTap: () {
                  Get.to(ThemeSettingsView());
                },
              ),
              space(1),
              CustomCardTile(
                title: "Connect",
                suffix: Icon(Icons.wifi),

                titleFontWeight: FontWeight.bold,
                onTap: () {
                  Get.to(ConnectionView());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
