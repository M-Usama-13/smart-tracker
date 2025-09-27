import 'package:dosebuddy/resources/general_imports.dart';

enum DateTimePickerMode { date, time, dateTime }

class CustomDateTimePickerField extends StatefulWidget {
  final String hintText;
  final String? labelText;
  final DateTimePickerMode mode;
  final DateTime? initialDateTime;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Function(DateTime?)? onChanged;
  final EdgeInsetsGeometry? padding;
  final double elevation;
  final double borderRadius;
  final bool showBorder;

  const CustomDateTimePickerField({
    super.key,
    required this.hintText,
    this.labelText,
    this.mode = DateTimePickerMode.date,
    this.initialDateTime,
    this.firstDate,
    this.lastDate,
    this.onChanged,
    this.padding = const EdgeInsets.all(0),
    this.elevation = 0,
    this.borderRadius = 10,
    this.showBorder = true,
  });

  @override
  State<CustomDateTimePickerField> createState() =>
      _CustomDateTimePickerFieldState();
}

class _CustomDateTimePickerFieldState extends State<CustomDateTimePickerField> {
  DateTime? selectedDateTime;

  @override
  initState() {
    super.initState();
    selectedDateTime = widget.initialDateTime;
  }

  @override
  Widget build(BuildContext context) {
    Color fillColor =
        Theme.of(context).bottomAppBarTheme.color ?? Colors.grey.shade200;

    return Padding(
      padding: widget.padding ?? const EdgeInsets.all(0),
      child: InkWell(
        onTap: pickDateTime,
        child: Material(
          color: Colors.transparent,
          elevation: widget.elevation,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
          child: InputDecorator(
            decoration: InputDecoration(
              alignLabelWithHint: true,
              labelText: widget.labelText,
              floatingLabelBehavior: FloatingLabelBehavior.always,
              hintText: widget.hintText,
              hintStyle: TextStyle(
                color: Theme.of(
                  context,
                ).textTheme.displayMedium!.color!.withOpacity(.5),
                fontWeight: FontWeight.normal,
                fontSize: 14,
                fontFamily: AppFonts.primaryFont,
              ),
              labelStyle: TextStyle(color: Colors.grey.withOpacity(.75)),
              filled: false,
              fillColor: fillColor,
              suffixIcon: Icon(
                widget.mode == DateTimePickerMode.time
                    ? Icons.access_time
                    : Icons.calendar_today,
                size: 16,
                color: Theme.of(context).iconTheme.color!.withOpacity(0.5),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: BorderSide(
                  color: AppColors.primary.withOpacity(0.5),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: !widget.showBorder
                    ? BorderSide.none
                    : BorderSide(width: 1),
              ),
            ),
            child: Text(
              selectedDateTime != null
                  ? formatValue(selectedDateTime!)
                  : widget.hintText,
              style: TextStyle(
                fontSize: 14,
                fontFamily: AppFonts.primaryFont,
                color: selectedDateTime != null
                    ? Theme.of(context).textTheme.bodyMedium!.color
                    : Theme.of(
                        context,
                      ).textTheme.displayMedium!.color!.withOpacity(.5),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pickDateTime() async {
    DateTime initial =
        selectedDateTime ?? widget.initialDateTime ?? DateTime.now();

    DateTime? picked = widget.initialDateTime;

    if (widget.mode == DateTimePickerMode.date) {
      picked = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: widget.firstDate ?? DateTime(1900),
        lastDate: widget.lastDate ?? DateTime(2100),
      );
    } else if (widget.mode == DateTimePickerMode.time) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(initial),
      );
      if (pickedTime != null) {
        picked = DateTime(
          initial.year,
          initial.month,
          initial.day,
          pickedTime.hour,
          pickedTime.minute,
        );
      }
    } else if (widget.mode == DateTimePickerMode.dateTime) {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: widget.firstDate ?? DateTime(1900),
        lastDate: widget.lastDate ?? DateTime(2100),
      );
      if (pickedDate != null) {
        TimeOfDay? pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(initial),
        );
        if (pickedTime != null) {
          picked = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        } else {
          picked = pickedDate;
        }
      }
    }

    if (picked != null) {
      setState(() => selectedDateTime = picked);
      widget.onChanged?.call(picked);
    }
  }

  String formatValue(DateTime dt) {
    if (widget.mode == DateTimePickerMode.time) {
      return "${twoDigits(dt.hour)}:${twoDigits(dt.minute)}";
    } else if (widget.mode == DateTimePickerMode.dateTime) {
      return "${dt.year}-${twoDigits(dt.month)}-${twoDigits(dt.day)} "
          "${twoDigits(dt.hour)}:${twoDigits(dt.minute)}";
    } else {
      return "${dt.year}-${twoDigits(dt.month)}-${twoDigits(dt.day)}";
    }
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');
}
