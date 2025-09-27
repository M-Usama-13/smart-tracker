import 'package:dosebuddy/resources/general_imports.dart';

class CustomCheckboxListTile extends StatelessWidget {
  CustomCheckboxListTile({
    super.key,
    required this.selected,
    required this.onChanged,
    this.onTap,
    this.body,
    this.divider = false,
  });

  final bool selected;
  void Function(bool?)? onChanged;
  void Function()? onTap;
  Widget? body;
  bool divider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 30,
              child: FittedBox(
                child: Checkbox(
                  fillColor: WidgetStateProperty.all(
                    !selected ? AppColors.white : AppColors.primary,
                  ),
                  checkColor: AppColors.white,
                  activeColor: AppColors.primary,
                  side: BorderSide(
                    color: selected
                        ? AppColors.primary
                        : Theme.of(context).iconTheme.color!,
                  ),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: selected
                          ? AppColors.primary
                          : Theme.of(context).iconTheme.color!,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  value: selected,
                  onChanged: onChanged,
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(onTap: onTap, child: body ?? SizedBox()),
            ),
          ],
        ),
        if (divider) Divider(),
      ],
    );
  }
}
