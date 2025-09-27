import 'package:dosebuddy/resources/general_imports.dart';

class CustomChip extends StatelessWidget {
  CustomChip({
    super.key,
    required this.label,
    this.selected = false,
    this.deletable = false,
    this.onTap,
    this.onDelete,
    this.radius = 10,
    this.fontWeight = FontWeight.bold,
    this.sizeMultiple = 1.0,
  });

  final String label;
  final bool selected;
  final bool deletable;
  final void Function()? onTap;
  final void Function()? onDelete;
  final double radius;
  final FontWeight fontWeight;
  final double sizeMultiple;

  @override
  Widget build(BuildContext context) {
    final baseFontSize = AppFonts.mini * sizeMultiple;
    final horizontalPadding = 10.0 * sizeMultiple;
    final verticalPadding = 6.0 * sizeMultiple;
    final iconSize = 16.0 * sizeMultiple;

    return Padding(
      padding: EdgeInsets.only(
        right: 6 * sizeMultiple,
        top: 6 * sizeMultiple,
        bottom: 6 * sizeMultiple,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius * sizeMultiple),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: selected || deletable
                ? AppColors.primary.withOpacity(0.1)
                : Colors.transparent,
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : Theme.of(context).dividerColor,
            ),
            borderRadius: BorderRadius.circular(radius * sizeMultiple),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: CustomTextWidget(
                  text: label,
                  fontSize: baseFontSize,
                  fontWeight: fontWeight,
                  opacity: selected ? 0.8 : 0.6,
                  color: selected ? AppColors.primary : null,
                ),
              ),
              if (deletable && onDelete != null) ...[
                InkWell(
                  borderRadius: BorderRadius.circular(20 * sizeMultiple),
                  onTap: onDelete,
                  child: Icon(
                    Icons.close,
                    size: iconSize,
                    // color: selected
                    //     ? AppColors.primary
                    //     : AppColors.red.withValues(alpha: 0.7),
                  ),
                ),
                space(0.5 * sizeMultiple),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
