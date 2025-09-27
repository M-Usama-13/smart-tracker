import 'package:dosebuddy/resources/general_imports.dart';

class CustomDoseTile extends StatelessWidget {
  final dynamic doseTime;
  final dynamic pillCount;

  const CustomDoseTile({
    super.key,
    required this.doseTime,
    required this.pillCount,
  });

  String getRelativeDay(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return "Today";
    if (target == today.add(const Duration(days: 1))) return "Tomorrow";
    if (target == today.subtract(const Duration(days: 1))) return "Yesterday";

    return DateFormat.EEEE().format(date);
  }

  String getRemainingTime(DateTime date) {
    final now = DateTime.now();
    final diff = date.difference(now);

    if (diff.isNegative) {
      return "Already passed";
    } else if (diff.inHours < 1) {
      return "${diff.inMinutes} minutes";
    } else {
      return "${diff.inHours} hours";
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedTime = DateFormat.jm().format(doseTime);
    final relativeDay = getRelativeDay(doseTime);
    final remaining = getRemainingTime(doseTime);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            space(0.5),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(AppGraphics.pillsPng, width: 20),
            ),
            space(1),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextWidget(
                        text: "$pillCount Pills",
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                      if (doseTime.difference(DateTime.now()) <
                          Duration(hours: 24))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: CustomTextWidget(
                            text: remaining,
                            fontSize: AppFonts.xSmall,
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                  space(0.5),
                  CustomTextWidget(
                    text: "$formattedTime, $relativeDay",
                    fontWeight: FontWeight.w500,
                    opacity: 0.6,
                    fontSize: AppFonts.xSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
