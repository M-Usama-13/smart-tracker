import 'package:dosebuddy/resources/general_imports.dart';

class AppUtils {
  static unfocus() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      webBgColor: "linear-gradient(to right, #87CEEB, #0000FF)",
    );
  }

  static String formatDate(DateTime date) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(date);
  }

  static String formatTime(DateTime date) {
    final DateFormat formatter = DateFormat('h:mma');
    return formatter.format(date);
  }

  static Future<DateTime?> pickDateTime(
    BuildContext context, {
    DateTimePickerMode mode = DateTimePickerMode.dateTime,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    initialDate ??= DateTime.now();
    firstDate ??= DateTime(1900);
    lastDate ??= DateTime(2100);

    switch (mode) {
      case DateTimePickerMode.date:
        return await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
      case DateTimePickerMode.time:
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(initialDate),
        );
        if (time != null) {
          return DateTime(
            initialDate.year,
            initialDate.month,
            initialDate.day,
            time.hour,
            time.minute,
          );
        }
        return null;
      case DateTimePickerMode.dateTime:
        final date = await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
        if (date == null) return null;
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(initialDate),
        );
        if (time == null) return null;
        return DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        );
    }
  }
}

enum DateTimePickerMode { date, time, dateTime }
