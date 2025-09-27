import 'package:dosebuddy/resources/general_imports.dart';

bool darkModeOn(context) => Theme.of(context).brightness == Brightness.dark;

class AppTheme {
  static lightTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      primarySwatch: Colors.blueGrey,
      scaffoldBackgroundColor: AppColors.lightBackground,
      canvasColor: AppColors.lightBackground,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        toolbarHeight: 45,
        shadowColor: AppColors.lightIcon.withOpacity(0.2),
        foregroundColor: AppColors.lightTextPrimary,
        surfaceTintColor: AppColors.lightBackground,
        backgroundColor: AppColors.lightBackground,
        titleTextStyle: const TextStyle(color: AppColors.primary),
        iconTheme: IconThemeData(color: AppColors.primary),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.lightBackground,
        surfaceTintColor: AppColors.lightBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(0),
            bottomRight: Radius.circular(0),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStateProperty.all(
            AppColors.lightTextSecondary.withOpacity(0.8),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStateProperty.all(AppColors.lightIcon),
        ),
      ),
      sliderTheme: SliderThemeData(
        overlayShape: SliderComponentShape.noOverlay,
        showValueIndicator: ShowValueIndicator.always,
        minThumbSeparation: 0,
      ),
      dialogTheme: DialogThemeData(
        surfaceTintColor: AppColors.lightBackground,
        backgroundColor: AppColors.lightBackground,
        actionsPadding: const EdgeInsets.all(4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all(AppColors.primary),
        fillColor: WidgetStateProperty.all(AppColors.lightCard),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(width: 0.5, color: AppColors.lightBackground),
        ),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: const BorderSide(width: 0.5, color: AppColors.lightBackground),
      ),
      chipTheme: ChipThemeData(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        pressElevation: 2,
        labelPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        disabledColor: AppColors.lightBackground,
        selectedColor: AppColors.primary.withOpacity(0.3),
        side: BorderSide(
          width: 1,
          color: AppColors.lightBorder.withOpacity(0.2),
        ),
        shape: const StadiumBorder(),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.lightCard,
        dividerColor: AppColors.lightBorder,
        surfaceTintColor: AppColors.lightCard,
        rangePickerBackgroundColor: AppColors.primary,
        dayOverlayColor: WidgetStatePropertyAll(AppColors.primary),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.lightBackground,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: AppColors.lightIcon.withOpacity(0.2)),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: AppColors.lightIcon.withOpacity(0.2)),
        ),
        backgroundColor: AppColors.lightCard,
        collapsedBackgroundColor: AppColors.lightCard,
        iconColor: AppColors.lightIcon,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(AppColors.accent),
        trackColor: WidgetStateProperty.all(AppColors.lightCard),
        trackOutlineColor: WidgetStateProperty.all(AppColors.lightBorder),
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: AppColors.lightIcon.withOpacity(0.2)),
        ),
        color: AppColors.lightCard,
        surfaceTintColor: AppColors.lightCard,
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        filled: true,
        fillColor: AppColors.lightCard,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.primary.withOpacity(0.5),
            width: 2,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.lightBorder.withOpacity(0.2),
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.lightBorder.withOpacity(0.2),
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.error.withOpacity(0.7),
            width: 2,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.lightBorder.withOpacity(0.2),
            width: 2,
          ),
        ),
        focusColor: AppColors.primary,
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          focusColor: AppColors.primary,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
          color: AppColors.lightTextPrimary,
          fontSize: 16,
        ),
        displayLarge: TextStyle(
          color: AppColors.lightTextPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        displayMedium: TextStyle(
          color: AppColors.lightTextPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      primaryIconTheme: const IconThemeData(color: AppColors.lightIcon),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.lightCard,
        shape: CircleBorder(),
        elevation: 1,
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        elevation: 0,
        color: AppColors.lightCard,
        surfaceTintColor: AppColors.lightCard,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        elevation: 2,
        backgroundColor: AppColors.lightCard,
      ),
      iconTheme: const IconThemeData(color: AppColors.lightIcon),
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.lightCard,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: AppColors.lightBorder.withOpacity(0.2),
            width: 1,
          ),
        ),
        textStyle: const TextStyle(
          color: AppColors.lightTextPrimary,
          fontSize: 14,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.lightIcon,
        indicator: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.primary, width: 2.0),
          ),
        ),
        labelStyle: TextStyle(
          color: AppColors.lightTextPrimary,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        labelPadding: EdgeInsets.symmetric(horizontal: 8.0),
      ),
    );
  }

  static darkTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      primarySwatch: Colors.blueGrey,
      scaffoldBackgroundColor: AppColors.darkBackground,
      canvasColor: AppColors.darkBackground,
      primaryColor: AppColors.darkBackground,
      brightness: Brightness.dark,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        toolbarHeight: 45,
        shadowColor: AppColors.lightIcon.withOpacity(0.2),
        backgroundColor: AppColors.darkBackground,
        surfaceTintColor: AppColors.darkBackground,

        titleTextStyle: const TextStyle(color: AppColors.darkTextPrimary),
        iconTheme: const IconThemeData(color: AppColors.primary),
        actionsIconTheme: const IconThemeData(color: AppColors.darkTextPrimary),
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        elevation: 2,
        color: AppColors.darkCard,
        surfaceTintColor: AppColors.darkCard,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.darkBackground,
        surfaceTintColor: AppColors.darkBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(0),
            bottomRight: Radius.circular(0),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        filled: true,
        fillColor: AppColors.darkCard,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.darkIcon.withOpacity(0.8),
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.darkIcon.withOpacity(0.3),
            width: 1,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: AppColors.darkIcon.withOpacity(0.3),
            width: 1,
          ),
        ),
        focusColor: AppColors.darkBackground,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      primaryIconTheme: const IconThemeData(color: AppColors.lightIcon),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStateProperty.all(
            AppColors.darkTextSecondary.withOpacity(0.8),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStateProperty.all(
            AppColors.darkTextSecondary.withOpacity(0.8),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(AppColors.accent),
        trackColor: WidgetStateProperty.all(AppColors.darkCard),
        trackOutlineColor: WidgetStateProperty.all(AppColors.darkBorder),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.black,
        surfaceTintColor: AppColors.black,
        shadowColor: AppColors.black,
        actionsPadding: const EdgeInsets.all(4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      chipTheme: ChipThemeData(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        selectedColor: AppColors.primary.withOpacity(0.8),
        disabledColor: AppColors.darkBackground,
        side: const BorderSide(width: 1, color: AppColors.darkBorder),
        shape: const StadiumBorder(),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.darkCard,
        dividerColor: AppColors.darkBorder,
        surfaceTintColor: AppColors.darkCard,
        rangePickerBackgroundColor: AppColors.primary,
        dayOverlayColor: WidgetStatePropertyAll(AppColors.primary),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.darkCard,
        surfaceTintColor: AppColors.darkCard,
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all(Colors.white),
        fillColor: WidgetStateProperty.all(AppColors.darkBackground),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(width: 1, color: AppColors.darkCard),
        ),
        side: BorderSide.none,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide.none,
        ),
        color: AppColors.darkCard,
        surfaceTintColor: AppColors.darkCard,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: AppColors.darkIcon.withOpacity(0.2)),
        ),
        backgroundColor: AppColors.darkCard,
        collapsedBackgroundColor: AppColors.darkCard,
        iconColor: AppColors.darkIcon,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.darkCard,
        shape: CircleBorder(),
        elevation: 1,
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(color: AppColors.darkTextPrimary, fontSize: 16),
        displayLarge: TextStyle(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        displayMedium: TextStyle(
          color: AppColors.darkTextPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      iconTheme: const IconThemeData(color: AppColors.primary),
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.darkCard,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: AppColors.darkBorder.withOpacity(0.5),
            width: 1,
          ),
        ),
        textStyle: const TextStyle(
          color: AppColors.darkTextPrimary,
          fontSize: 14,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.darkTextPrimary,
        unselectedLabelColor: AppColors.darkIcon,
        indicator: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.darkTextPrimary, width: 2.0),
          ),
        ),
        labelStyle: TextStyle(
          color: AppColors.darkTextPrimary,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        labelPadding: EdgeInsets.symmetric(horizontal: 8.0),
      ),
    );
  }
}
