import 'package:dosebuddy/resources/general_imports.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String selectedItem = "Dashboard";
  Widget currentScreen = DashboardView();
  DateTime? selectedDate;
  final TextEditingController dosesController = TextEditingController();
  final dateController = TextEditingController();


  @override
  void dispose() {
    dosesController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(child: currentScreen),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Material(
              color: darkModeOn(context) ? AppColors.black : null,
              elevation: 4,
              borderRadius: BorderRadius.circular(100),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  spaceW(1),
                  buildBottomNavItem(
                    svgName: AppGraphics.dashboardSvg,
                    title: "Dashboard",
                    screen: DashboardView(),
                  ),
                  buildBottomNavItem(
                    svgName: AppGraphics.tasksSvg,
                    title: "Schedule",
                    screen: ScheduleView(),
                  ),
                  buildBottomNavItem(
                    svgName: AppGraphics.profileSvg,
                    title: "Profile",
                    screen: MenuView(),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FloatingActionButton(
                      elevation: 4,
                      onPressed: () {
                        showCustomDialog(
                          context,
                          backgroundColor: darkModeOn(context)
                              ? AppColors.black
                              : null,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Center(
                                child: CustomTextWidget(
                                  text: "Add Dose",
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppFonts.large,
                                ),
                              ),
                              space(1),
                              CustomInputField(
                                inputController: dosesController,
                                hintText: "Number of doses",
                                inputType: TextInputType.number,
                                suffix: Image.asset(
                                  AppGraphics.pillsPng,
                                  width: 20,
                                ),
                              ),
                              space(1),
                              CustomInputField(
                                hintText: selectedDate != null
                                    ? "${DateFormat('EEEE, MMMM d, y').format(selectedDate!)}\n${DateFormat('h:mm a').format(selectedDate!)}"
                                    : "Select Date & Time",
                                inputType: TextInputType.datetime,
                                inputController: dateController,
                                minLines: 1,
                                maxLines: 2,
                                enabled: false,
                                suffix: CustomSVGPicture(
                                  svgName: AppGraphics.tasksSvg,
                                  size: 20,
                                ),
                                onTap: () async {
                                  final date = await AppUtils.pickDateTime(
                                    context,
                                  );
                                  if (date != null) {
                                    setState(() {
                                      selectedDate = date;
                                      dateController.text =
                                      "${DateFormat('EEEE, MMMM d, y').format(date)}\n${DateFormat('h:mm a').format(date)}";
                                    });
                                  }
                                },
                              ),
                              space(1),
                              Consumer<RTDBScheduleProvider>(
                                builder: (context, provider, child) {
                                  return CustomButton(
                                    text: "Add",
                                    isLoading: provider.isLoading,
                                    onPressed: () async {
                                      if (dosesController.text.isEmpty) {
                                        AppUtils.showToast(
                                          "Please enter number of doses",
                                        );
                                        return;
                                      }
                                      if (selectedDate == null) {
                                        AppUtils.showToast(
                                          "Please select date and time",
                                        );
                                        return;
                                      }

                                      final success = await provider
                                          .addSchedule(
                                        numberOfDoses: int.parse(
                                          dosesController.text,
                                        ),
                                        scheduleDateTime: selectedDate!,
                                      );

                                      if (success) {
                                        Get.back();
                                        dosesController.clear();
                                        selectedDate = null;
                                        AppUtils.showToast(
                                          "Schedule added successfully",
                                        );
                                      }
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      backgroundColor: AppColors.primary,
                      child: CustomSVGPicture(
                        svgName: AppGraphics.addCircleSvg,
                        color: AppColors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomNavItem({
    required String svgName,
    required String title,
    required Widget screen,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          selectedItem = title;
          currentScreen = screen;

          setState(() {});
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            spaceH(1),
            CustomSVGPicture(
              svgName: svgName,
              opacity: selectedItem == title ? 1 : 0.5,
            ),
            spaceH(0.5),
            CustomTextWidget(
              text: title,
              fontSize: AppFonts.xMini,
              fontWeight: FontWeight.bold,
              opacity: selectedItem == title ? 1 : 0.5,
            ),
            spaceH(1),
          ],
        ),
      ),
    );
  }
}
