import 'package:dosebuddy/resources/general_imports.dart';

class ScheduleView extends StatefulWidget {
  const ScheduleView({super.key});

  @override
  State<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends State<ScheduleView> {
  String selectedTag = "All";

  List<String> getTags() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    List<String> tags = ["All"];

    // Add weekdays starting today up to Sunday
    for (int i = 0; i < 7 - (today.weekday - 1); i++) {
      final day = today.add(Duration(days: i));
      tags.add(DateFormat.E().format(day)); // Mon, Tue, ...
    }

    // Add one short tag for doses after this week
    tags.add("Later");

    return tags;
  }

  List<Map<String, dynamic>> getFilteredDoses(
      List<Map<String, dynamic>> doses,
      ) {
    if (selectedTag == "All") return doses;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return doses.where((dose) {
      final doseDate = DateTime(
        dose["doseTime"].year,
        dose["doseTime"].month,
        dose["doseTime"].day,
      );

      if (selectedTag == "Later") {
        final endOfWeek = today.add(Duration(days: 7 - today.weekday));
        return doseDate.isAfter(endOfWeek);
      }

      final tagIndex = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
          .indexOf(selectedTag);

      if (tagIndex == -1) return false;

      final targetWeekday = tagIndex + 1;

      final daysUntil = (targetWeekday - today.weekday + 7) % 7;
      final targetDay = today.add(Duration(days: daysUntil));

      return doseDate.year == targetDay.year &&
          doseDate.month == targetDay.month &&
          doseDate.day == targetDay.day;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tags = getTags();

    return Scaffold(
      appBar: CustomAppBar(
        title: "Your Dose Schedule",
        actions: [
          CustomIconButton(onTap: () {}, svgName: AppGraphics.notificationSvg),
          space(2),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Tag selector
            AppBar(
              scrolledUnderElevation: 4,
              automaticallyImplyLeading: false,
              titleSpacing: 0,
              title: SizedBox(
                height: 40,
                child: ListView.builder(
                  padding: screenPadding(context),
                  scrollDirection: Axis.horizontal,
                  itemCount: tags.length,
                  itemBuilder: (context, index) {
                    final tag = tags[index];
                    return CustomChip(
                      label: tag,
                      selected: selectedTag == tag,
                      onTap: () {
                        setState(() {
                          selectedTag = tag;
                        });
                      },
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: Consumer<RTDBScheduleProvider>(
                builder: (context, provider, child) {
                  final doses = provider.schedules.map((s) {
                    return {
                      "doseTime": s.scheduleDateTime,
                      "pillCount": s.numberOfDoses,
                    };
                  }).toList();

                  final filteredDoses = getFilteredDoses(doses);

                  return ListView.builder(
                    padding: screenPadding(context),
                    itemCount: filteredDoses.length,
                    itemBuilder: (context, index) {
                      final dose = filteredDoses[index];
                      return CustomDoseTile(
                        doseTime: dose["doseTime"],
                        pillCount: dose["pillCount"],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
