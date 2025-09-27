import 'package:dosebuddy/resources/general_imports.dart';

class CustomDispensingTile extends StatelessWidget {
  final dynamic dispensedTime;
  final dynamic pillCount;

  const CustomDispensingTile({
    super.key,
    required this.dispensedTime,
    required this.pillCount,
  });

  String getRelativeDay(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return "Today";
    if (target == today.subtract(const Duration(days: 1))) return "Yesterday";
    if (target.isBefore(today.subtract(const Duration(days: 1)))) {
      return DateFormat('MMM d').format(date);
    }

    return DateFormat.EEEE().format(date);
  }

  String getTimeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return "Just now";
    } else if (diff.inHours < 1) {
      return "${diff.inMinutes} minutes ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} hours ago";
    } else {
      return "${diff.inDays} days ago";
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedTime = DateFormat.jm().format(dispensedTime);
    final relativeDay = getRelativeDay(dispensedTime);
    final timeAgo = getTimeAgo(dispensedTime);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: CustomSVGPicture(
                svgName: AppGraphics.dispenseSvg,
                size: 20,
                applyColor: false,
              ),
            ),
            space(1),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: "$pillCount Pills Dispensed",
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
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
            if (dispensedTime.difference(DateTime.now()) < Duration(hours: 24))
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: CustomTextWidget(
                  text: timeAgo,
                  fontSize: AppFonts.xSmall,
                  color: AppColors.primary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
