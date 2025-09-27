import 'package:dosebuddy/resources/general_imports.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchDosesFromDB();
    });
  }

  Future<void> fetchDosesFromDB() async {
    setState(() => isLoading = true);
    final rtdbProvider = context.read<RTDBScheduleProvider>();
    await rtdbProvider.getSchedules();
    setState(() => isLoading = false); // Data loaded
  }



  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final rtdbProvider = context.watch<RTDBScheduleProvider>();
    final allDoses = rtdbProvider.schedules.map((s) {
      final dt = s.scheduleDateTime is DateTime
          ? s.scheduleDateTime
          : DateTime.parse(s.scheduleDateTime.toString());

      return {"doseTime": dt, "pillCount": s.numberOfDoses};
    }).toList();

    final upcomingDoses =
        allDoses
            .where((d) => (d["doseTime"] as DateTime).isAfter(DateTime.now()))
            .toList()
          ..sort(
            (a, b) => (a["doseTime"] as DateTime).compareTo(
              b["doseTime"] as DateTime,
            ),
          );

    final topUpcomingDoses = upcomingDoses.length > 3
        ? upcomingDoses.sublist(0, 3)
        : upcomingDoses;

    final recentDispenses =
        allDoses
            .where((d) => (d["doseTime"] as DateTime).isBefore(DateTime.now()))
            .toList()
          ..sort(
            (a, b) => (b["doseTime"] as DateTime).compareTo(
              a["doseTime"] as DateTime,
            ),
          );

    final nextDose = upcomingDoses.isNotEmpty ? upcomingDoses.first : null;

    String pillCount = "";
    String remainingText = "";
    String doseTimeString = "";

    if (nextDose != null) {
      final doseTime = nextDose["doseTime"] as DateTime;
      pillCount = '${nextDose["pillCount"] ?? 0} Pills';


      final now = DateTime.now();
      final remainingDuration = doseTime.difference(now);

      if (remainingDuration.inHours > 0) {
        remainingText = "${remainingDuration.inHours} hours remaining";
      } else if (remainingDuration.inMinutes > 0) {
        remainingText = "${remainingDuration.inMinutes} minutes remaining";
      } else {
        remainingText = "Due now";
      }

      doseTimeString = DateFormat.jm().format(doseTime);
    }

    return Scaffold(
      body: Padding(
        padding: screenPadding(context),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              space(4),
              buildGreeting(),

              if (nextDose != null)
                buildCard(
                  pillCount: pillCount,
                  remainingText: remainingText,
                  doseTime: doseTimeString,
                ),
              space(2),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomTextWidget(text: "Upcoming Doses ⏰", opacity: 0.5),
                    CustomTextWidget(
                      text: "View all",
                      opacity: 0.5,
                      onPressed: () {
                        Get.to(() => ScheduleView());
                      },
                    ),
                  ],
                ),
              ),

              if (topUpcomingDoses.isNotEmpty)
                ...topUpcomingDoses.map(
                  (dose) => CustomDoseTile(
                    doseTime: dose["doseTime"],
                    pillCount: dose["pillCount"],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomTextWidget(
                    text: "No scheduled doses",
                    opacity: 0.5,
                    fontSize: AppFonts.small,
                  ),
                ),

              space(2),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomTextWidget(
                      text: "Recent Dispensings 💊",
                      opacity: 0.5,
                    ),
                    CustomTextWidget(
                      text: "View all",
                      opacity: 0.5,
                      onPressed: () {
                        Get.to(() => ScheduleView());
                      },
                    ),
                  ],
                ),
              ),
              if (recentDispenses.isNotEmpty)
                ...recentDispenses.map(
                  (dose) => CustomDispensingTile(
                    dispensedTime: dose["doseTime"],
                    pillCount: dose["pillCount"],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomTextWidget(
                    text: "No recent dispensing",
                    opacity: 0.5,
                    fontSize: AppFonts.small,
                  ),
                ),

              spaceH(15),
            ],
          ),
        ),
      ),
    );
  }

  Padding buildGreeting() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                spaceH(2),
                CustomTextWidget(text: "${getGreeting()} 👋", opacity: 0.5),
                spaceH(1),
                CustomTextWidget(
                  text: "How Are You Today?",
                  fontWeight: FontWeight.bold,
                  fontSize: AppFonts.large,
                ),
                spaceH(1),
              ],
            ),
          ),
          CustomIconButton(
            onTap: () {
              Get.to(NotificationsView());
            },
            svgName: AppGraphics.notificationSvg,
            iconSize: 25,
          ),
        ],
      ),
    );
  }

  String getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  Widget buildCard({
    required String pillCount,
    required String remainingText,
    required doseTime,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Image.asset(AppGraphics.dashboardCardPng, width: 120),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(AppGraphics.pillsPng, width: 10),
                    ),
                    space(1),
                    Expanded(
                      child: CustomTextWidget(
                        text: "Next Dose",
                        color: Colors.white.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                        fontSize: AppFonts.small,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: CustomTextWidget(
                        text: remainingText,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: AppFonts.xSmall,
                      ),
                    ),
                  ],
                ),
                space(2),
                CustomTextWidget(
                  text: pillCount,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: AppFonts.xLarge,
                ),
                space(1),
                Row(
                  children: [
                    CustomSVGPicture(
                      svgName: AppGraphics.tasksSvg,
                      color: Colors.white.withOpacity(0.8),
                      size: 16,
                    ),
                    spaceW(0.5),
                    CustomTextWidget(
                      text: doseTime,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                      fontSize: AppFonts.small,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
