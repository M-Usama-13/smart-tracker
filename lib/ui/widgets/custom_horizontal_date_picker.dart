import 'package:dosebuddy/resources/general_imports.dart';
import 'package:flutter/material.dart';

class CustomHorizontalDatePicker extends StatefulWidget {
  final Function(DateTime) onChange;
  final double height;
  final DateTime initialDate; // New argument for initial date

  CustomHorizontalDatePicker({
    super.key,
    required this.onChange,
    this.height = 100.0,
    DateTime? initialDate,
  }) : initialDate =
           initialDate ?? DateTime.now(); // Default to current date if null

  @override
  CustomHorizontalDatePickerState createState() =>
      CustomHorizontalDatePickerState();
}

class CustomHorizontalDatePickerState
    extends State<CustomHorizontalDatePicker> {
  late DateTime selectedDate;
  late DateTime currentMonth;
  List<int> years = [];
  List<String> months = [];
  List<DateTime> dates = [];
  ScrollController scrollController = ScrollController();
  double itemWidth = 50.0; // Width of each date item
  double padding = 0.0; // Right margin of each date item

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      widget.initialDate.day,
    );
    currentMonth = DateTime(widget.initialDate.year, widget.initialDate.month);
    generateYears();
    generateMonths();
    generateDates();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollToCurrentDate();
    });
    scrollController.addListener(_onScroll);
  }

  void generateYears() {
    int currentYear = selectedDate.year;
    for (int i = currentYear - 20; i <= currentYear + 20; i++) {
      years.add(i);
    }
  }

  void generateMonths() {
    months = List.generate(
      12,
      (index) => DateFormat.MMM().format(DateTime(0, index + 1)),
    );
  }

  void generateDates() {
    dates.clear();
    DateTime startDate = DateTime(selectedDate.year, 1, 1);
    DateTime endDate = DateTime(selectedDate.year, 12, 31);
    while (startDate.isBefore(endDate)) {
      dates.add(startDate);
      startDate = startDate.add(const Duration(days: 1));
    }
  }

  void onYearSelected(int year) {
    setState(() {
      selectedDate = DateTime(year, selectedDate.month, selectedDate.day);
      generateDates();
      scrollToCurrentDate();
      widget.onChange(selectedDate);
    });
  }

  void onMonthSelected(int monthIndex) {
    setState(() {
      currentMonth = DateTime(selectedDate.year, monthIndex + 1, 1);
      scrollToCurrentMonth();
    });
  }

  void onDateSelected(DateTime date) {
    setState(() {
      selectedDate = DateTime(date.year, date.month, date.day);
    });
    scrollToCurrentDate();
    widget.onChange(selectedDate);
  }

  void scrollToCurrentMonth() {
    final startOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final midOfMonth = startOfMonth.add(
      Duration(
        days:
            (DateUtils.getDaysInMonth(currentMonth.year, currentMonth.month) /
                    2)
                .floor(),
      ),
    );
    final selectedIndex = dates.indexWhere(
      (date) =>
          date.day == midOfMonth.day &&
          date.month == midOfMonth.month &&
          date.year == midOfMonth.year,
    );
    if (selectedIndex != -1) {
      final double totalWidth = (itemWidth + padding) * selectedIndex;
      final double centerOffset =
          totalWidth - (MediaQuery.of(context).size.width / 2 - itemWidth / 2);
      scrollController.animateTo(
        centerOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollToCurrentDate() {
    final selectedIndex = dates.indexWhere(
      (date) =>
          date.day == selectedDate.day &&
          date.month == selectedDate.month &&
          date.year == selectedDate.year,
    );
    if (selectedIndex != -1) {
      final double totalWidth = (itemWidth + padding) * selectedIndex + 10;
      final double centerOffset =
          totalWidth - (MediaQuery.of(context).size.width / 2 - itemWidth / 2);
      scrollController.animateTo(
        centerOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onScroll() {
    final position = scrollController.offset;
    final index = (position / (itemWidth + padding)).round();
    if (index >= 0 && index < dates.length) {
      final newDate = dates[index];
      setState(() {
        // selectedDate =
        //     DateTime(selectedDate.year, newDate.month, selectedDate.day);
        currentMonth = DateTime(newDate.year, newDate.month, newDate.day);
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // IconButton(
            //   onPressed: () {
            //     scrollToCurrentDate();
            //   },
            //   icon: const Icon(Icons.arrow_circle_up_outlined),
            // ),
            // const Spacer(),
            // GestureDetector(
            //   onTap: () => _showMonthPicker(context),
            //   child: Container(
            //     padding: const EdgeInsets.symmetric(
            //       vertical: 12,
            //       horizontal: 8,
            //     ),
            //     child: Row(
            //       children: [
            //         Text(
            //           DateFormat.MMM().format(DateTime(0, currentMonth.month)),
            //           style: const TextStyle(fontWeight: FontWeight.bold),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            // GestureDetector(
            //   onTap: () => _showYearPicker(context),
            //   child: Container(
            //     padding: const EdgeInsets.symmetric(
            //       vertical: 12,
            //       horizontal: 8,
            //     ),
            //     child: Row(
            //       children: [
            //         Text(
            //           '${selectedDate.year}',
            //           style: const TextStyle(fontWeight: FontWeight.bold),
            //         ),
            //         const Icon(Icons.arrow_drop_down),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
        // Day Selector
        SizedBox(
          height: widget.height * 3 / 4,
          child: ListView.builder(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            itemBuilder: (context, index) {
              bool isSelected =
                  dates[index].day == selectedDate.day &&
                  dates[index].month == selectedDate.month &&
                  dates[index].year == selectedDate.year;
              return GestureDetector(
                onTap: () => onDateSelected(dates[index]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Container(
                    width: itemWidth,
                    margin: EdgeInsets.only(right: padding),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : null,
                      borderRadius: BorderRadius.circular(8.0),
                      // gradient: isSelected
                      //     ? LinearGradient(
                      //         colors: [
                      //           Theme.of(context).primaryColor,
                      //           Theme.of(context).primaryColor.withOpacity(0.8),
                      //         ],
                      //         begin: Alignment.topLeft,
                      //         end: Alignment.bottomRight,
                      //         stops: const [0.0, 1.0],
                      //       )
                      //     : null,
                      // boxShadow: [
                      //   if (isSelected)
                      //     BoxShadow(
                      //       color: Colors.blue.withOpacity(0.5),
                      //       blurRadius: 0.5,
                      //       spreadRadius: 0.5,
                      //     ),
                      // ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat(
                            'EEE',
                          ).format(dates[index]), // Day of the week
                          style: TextStyle(
                            fontSize: 12.0,
                            color: isSelected ? Colors.white : null,
                          ),
                        ),
                        Text(
                          DateFormat(
                            'd',
                          ).format(dates[index]), // Day of the month
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : null,
                          ),
                        ),
                        Text(
                          DateFormat(
                            'MMM',
                          ).format(dates[index]), // Month abbreviation
                          style: TextStyle(
                            fontSize: 12.0,
                            color: isSelected ? Colors.white : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showYearPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: SizedBox(
            height: 300.0,
            width: 200.0,
            child: ListView.builder(
              itemCount: years.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text('${years[index]}'),
                  onTap: () {
                    onYearSelected(years[index]);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showMonthPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: SizedBox(
            height: 300.0,
            width: 200.0,
            child: ListView.builder(
              itemCount: months.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(months[index]),
                  onTap: () {
                    onMonthSelected(index);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
