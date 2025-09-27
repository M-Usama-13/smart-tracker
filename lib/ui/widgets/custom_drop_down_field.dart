import 'package:dosebuddy/resources/general_imports.dart';

class CustomDropdownFormField<T> extends StatefulWidget {
  final List<T> items;
  final T? value;
  final List<T>? multiValues;
  final String hintText;
  final String? labelText;
  final Widget? prefix;
  final Widget? suffix;
  final Color? fillColor;
  final bool showBorder;
  final Function(T?)? onChanged;
  final Function(List<T>?)? onMultiChanged;
  final Function()? onTap;
  final bool enabled;
  final double borderRadius;
  final bool enableBorder;
  final String? Function(T?)? validator;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final FontWeight fontWeight;
  final bool isDense;
  final bool isCollapsed;
  final bool filled;
  final String Function(T?)? itemToString;
  final bool isMultiSelect;
  final bool enableSearch;

  const CustomDropdownFormField({
    super.key,
    required this.items,
    this.value,
    this.multiValues,
    required this.hintText,
    this.labelText,
    this.prefix,
    this.suffix,
    this.fillColor,
    this.onChanged,
    this.onMultiChanged,
    this.onTap,
    this.filled = false,
    this.enabled = true,
    this.borderRadius = 10,
    this.enableBorder = true,
    this.showBorder = true,
    this.validator,
    this.padding = const EdgeInsets.all(0),
    this.contentPadding,
    this.fontWeight = FontWeight.normal,
    this.isDense = false,
    this.isCollapsed = false,
    this.itemToString,
    this.isMultiSelect = false,
    this.enableSearch = false,
  });

  @override
  State<CustomDropdownFormField<T>> createState() =>
      _CustomDropdownFormFieldState<T>();
}

class _CustomDropdownFormFieldState<T>
    extends State<CustomDropdownFormField<T>> {
  late T? selectedValue;
  late List<T> selectedValues;
  String searchText = '';

  @override
  void initState() {
    super.initState();
    selectedValue = widget.value;
    selectedValues = widget.multiValues ?? [];
  }

  // ADD THIS METHOD - This is the key fix!
  @override
  void didUpdateWidget(CustomDropdownFormField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update internal state when widget properties change
    if (widget.value != oldWidget.value) {
      selectedValue = widget.value;
    }

    if (widget.multiValues != oldWidget.multiValues) {
      selectedValues = widget.multiValues ?? [];
    }
  }

  void _showCustomModalBottomSheet(BuildContext context) {
    widget.onTap?.call();

    showCustomBottomSheet(
      context,
      onClose: () {
        if (widget.isMultiSelect) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {});
            widget.onMultiChanged?.call(selectedValues);
          });
        }
      },
      child: StatefulBuilder(
        builder: (ctx, setModalState) {
          final filteredItems = widget.items.where((item) {
            final itemText = widget.itemToString?.call(item) ?? item.toString();
            return itemText.toLowerCase().contains(searchText.toLowerCase());
          }).toList();

          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.enableSearch)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: CustomInputField(
                      hintText: "Search...",
                      onChange: (val) {
                        setModalState(() {
                          searchText = val;
                        });
                      },
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (_, index) {
                      final item = filteredItems[index];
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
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
    final effectiveFillColor =
        widget.fillColor ?? Theme.of(context).cardTheme.color;

    final displayText = widget.isMultiSelect
        ? (selectedValues.isEmpty
              ? widget.hintText
              : selectedValues
                    .map((e) => widget.itemToString?.call(e) ?? e.toString())
                    .join(', '))
        : selectedValue != null
        ? widget.itemToString?.call(selectedValue) ?? selectedValue.toString()
        : widget.hintText;

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: widget.padding ?? const EdgeInsets.all(0),
          child: InkWell(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            onTap: widget.enabled
                ? () => _showCustomModalBottomSheet(context)
                : null,
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: widget.labelText,
                floatingLabelBehavior: FloatingLabelBehavior.always,
                filled: widget.filled,
                fillColor: effectiveFillColor,
                isDense: widget.isDense,
                isCollapsed: widget.isCollapsed,
                enabledBorder: _border(context),
                disabledBorder: _border(context),
                errorBorder: _border(context, opacity: 0.2),
                focusedErrorBorder: _border(context, opacity: 0.8),
                border: _border(context, opacity: 0.2),
                contentPadding:
                    widget.contentPadding ??
                    EdgeInsets.only(
                      left: widget.prefix == null ? 10 : 0,
                      right: widget.suffix == null ? 10 : 0,
                      top: 12,
                      bottom: 12,
                    ),
                prefixIcon: widget.prefix != null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [widget.prefix!],
                      )
                    : null,
                suffixIcon: widget.suffix != null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [widget.suffix!],
                      )
                    : const Icon(Icons.arrow_drop_down),
              ),
              child: CustomTextWidget(
                text: displayText,
                maxLines: 1,
                overFlow: TextOverflow.ellipsis,
                fontWeight: widget.fontWeight,
                opacity: displayText == widget.hintText ? 0.5 : 1,
                color:
                    (widget.isMultiSelect && selectedValues.isEmpty) ||
                        (!widget.isMultiSelect && selectedValue == null)
                    ? Theme.of(context).hintColor
                    : Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          ),
        );
      },
    );
  }

  OutlineInputBorder _border(BuildContext context, {double opacity = 0.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: !widget.showBorder ? BorderSide.none : BorderSide(width: 1),
    );
  }
}
