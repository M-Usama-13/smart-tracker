import 'package:dosebuddy/resources/general_imports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SP.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>()!;
}

class MyAppState extends State<MyApp> {
  void changeTheme(ThemeMode themeMode) async {
    setState(() {
      SP.setThemeMode(themeMode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: ScreenUtilInit(
        designSize: const Size(375, 810),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (context) => RTDBAppAuthProvider()),
              ChangeNotifierProvider(create: (context) => RTDBScheduleProvider()),
            ],

            child: GetMaterialApp(
              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),

              themeMode: SP.getThemeMode(),
              title: 'DoseBuddy',
              debugShowCheckedModeBanner: false,

              home: LoginView(),
            ),
          );
        },
      ),
    );
  }
}
