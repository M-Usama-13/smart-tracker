import 'package:dosebuddy/resources/general_imports.dart';

class CustomDropdownSelector<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final T? value;
  final List<T>? values;
  final bool isMultiSelect;
  final String Function(T?)? itemToString;
  final Function(T?)? onChanged;
  final Function(List<T>?)? onMultiChanged;
  final bool enableSearch;
  final Widget? suffix;
  final Widget? prefix;

  const CustomDropdownSelector({
    super.key,
    required this.title,
    required this.items,
    this.value,
    this.values,
    this.itemToString,
    this.onChanged,
    this.onMultiChanged,
    this.isMultiSelect = false,
    this.enableSearch = false,
    this.suffix,
    this.prefix,
  });

  @override
  State<CustomDropdownSelector<T>> createState() =>
      _CustomDropdownSelectorState<T>();
}

class _CustomDropdownSelectorState<T> extends State<CustomDropdownSelector<T>> {
  late T? selectedValue;
  late List<T> selectedValues;
  String searchText = '';

  @override
  void initState() {
    super.initState();
    selectedValue = widget.value;
    selectedValues = widget.values ?? [];
  }

  void _openSelectorBottomSheet(BuildContext context) {
    showCustomBottomSheet(
      context,
      onClose: () {
        if (widget.isMultiSelect) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            widget.onMultiChanged?.call(selectedValues);
          });
        }
      },
      child: StatefulBuilder(
        builder: (ctx, setModalState) {
          final filtered = widget.items.where((item) {
            final label = widget.itemToString?.call(item) ?? item.toString();
            return label.toLowerCase().contains(searchText.toLowerCase());
          }).toList();

          return SafeArea(
            child: Column(
              children: [
                if (widget.enableSearch)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: CustomInputField(
                      hintText: 'Search...',
                      onChange: (val) {
                        setModalState(() => searchText = val);
                      },
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final item = filtered[i];
                      final isSelected = widget.isMultiSelect
                          ? selectedValues.contains(item)
                          : selectedValue == item;

                      return ListTile(
                        leading: widget.isMultiSelect
                            ? Checkbox(
                                value: isSelected,
                                onChanged: (_) {
                                  setModalState(() {
                                    if (isSelected) {
                                      selectedValues.remove(item);
                                    } else {
                                      selectedValues.add(item);
                                    }
                                  });
                                },
                              )
                            : null,
                        title: CustomTextWidget(
                          text:
                              widget.itemToString?.call(item) ??
                              item.toString(),
                          fontWeight: FontWeight.bold,
                        ),
                        onTap: () {
                          if (widget.isMultiSelect) {
                            setModalState(() {
                              if (isSelected) {
                                selectedValues.remove(item);
                              } else {
                                selectedValues.add(item);
                              }
                            });
                          } else {
                            Navigator.of(context).pop();
                            setState(() => selectedValue = item);
                            widget.onChanged?.call(item);
                          }
                        },
                      );
                    },
                  ),
                ),
                if (widget.isMultiSelect)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          setState(() {});
                          widget.onMultiChanged?.call(selectedValues);
                        },
                        icon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            space(1),
                            CustomTextWidget(
                              text: "Done",
                              fontWeight: FontWeight.bold,
                            ),
                            space(1),
                            const Icon(Icons.check_circle, size: 20),
                            space(1),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => _openSelectorBottomSheet(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.prefix != null) ...[widget.prefix!, space(1)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: widget.title,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
            if (widget.suffix != null)
              widget.suffix!
            else
              const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}
