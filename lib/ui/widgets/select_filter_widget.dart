import 'package:dosebuddy/resources/general_imports.dart';

class SelectFilterWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;
  final EdgeInsetsGeometry? padding;

  const SelectFilterWidget({
    super.key,
    required this.filters,
    required this.selectedFilter,
    required this.onFilterSelected,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: ListView.builder(
        padding: padding ?? screenPadding(context),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          return CustomChip(
            label: filter,
            onTap: () => onFilterSelected(filter),
            selected: selectedFilter == filter,
          );
        },
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(40);
}
