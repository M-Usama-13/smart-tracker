import 'package:dosebuddy/resources/general_imports.dart';

class ThemeSettingsView extends StatefulWidget {
  const ThemeSettingsView({super.key});

  @override
  State<ThemeSettingsView> createState() => _ThemeSettingsViewState();
}

class _ThemeSettingsViewState extends State<ThemeSettingsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Your Theme"),
      body: Padding(
        padding: screenPadding(context),
        child: Column(
          children: [
            space(2),
            CustomCardTile(
              title: "Light Theme",
              subtitle: "Use light colors for the app interface",
              showBorder: true,
              suffix: SP.getThemeMode() == ThemeMode.light
                  ? Icon(Icons.check_circle, color: AppColors.green)
                  : Icon(Icons.circle_outlined, color: Colors.grey),
              onTap: () {
                MyApp.of(context).changeTheme(ThemeMode.light);
                setState(() {});
              },
            ),
            space(1),
            CustomCardTile(
              title: "Dark Theme",
              subtitle: "Use dark colors for the app interface",
              showBorder: true,
              suffix: SP.getThemeMode() == ThemeMode.dark
                  ? Icon(Icons.check_circle, color: AppColors.green)
                  : Icon(Icons.circle_outlined, color: Colors.grey),
              onTap: () {
                MyApp.of(context).changeTheme(ThemeMode.dark);
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
