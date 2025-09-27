import 'package:dosebuddy/resources/general_imports.dart';

class CustomRatingWidget extends StatelessWidget {
  double sizeMultiple;
  double rating;
  CustomRatingWidget({super.key, required this.rating, this.sizeMultiple = 1});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: const StadiumBorder(),
      color: Colors.red,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 4 * sizeMultiple,
          vertical: 3 * sizeMultiple,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.star_rounded,
              size: 15 * sizeMultiple,
              color: AppColors.white,
            ),
            space(0.5),
            CustomTextWidget(
              text: rating.toStringAsFixed(1),
              fontWeight: FontWeight.bold,
              fontSize: 10 * sizeMultiple,
              color: AppColors.white,
            ),
            space(0.5),
          ],
        ),
      ),
    );
  }
}
