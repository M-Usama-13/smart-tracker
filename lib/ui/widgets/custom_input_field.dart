import 'package:dosebuddy/resources/general_imports.dart';

class CustomInputField extends StatefulWidget {
  final TextEditingController? inputController;
  final String hintText;
  Color primary;
  final String? labelText;
  final bool obsecure;
  final bool readOnly;
  final bool showScrollBar;
  final FocusNode? focusNode;
  final TextInputAction? inputAction;
  final EdgeInsetsGeometry? padding;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool enabled;
  final Widget? suffix;
  final Widget? prefix;
  final Color? fillColor;
  final Function(String)? onChange;
  final TextInputType inputType;
  final String? Function(String?)? validator;
  void Function(String)? onSubmitted;
  void Function()? onTap;
  double elevation;
  double borderRadius;
  bool showBorder;
  bool filled;

  CustomInputField({
    super.key,
    this.maxLines,
    this.minLines = 1,
    this.onChange,
    this.onSubmitted,
    this.inputController,
    required this.hintText,
    this.labelText,
    this.padding = const EdgeInsets.all(0),
    this.enabled = true,
    this.inputAction = TextInputAction.next,
    this.validator,
    this.focusNode,
    this.maxLength,
    this.obsecure = false,
    this.filled = false,
    this.showScrollBar = false,
    this.prefix,
    this.suffix,
    this.primary = AppColors.primary,
    this.inputType = TextInputType.text,
    this.fillColor,
    this.onTap,
    this.elevation = 0,
    this.borderRadius = 10,
    this.showBorder = true,
    this.readOnly = false
  });

  @override
  State<CustomInputField> createState() => _CustomInputFieldFb1State();
}

class _CustomInputFieldFb1State extends State<CustomInputField> {
  bool obsecure = true;

  @override
  Widget build(BuildContext context) {
    widget.primary = Theme.of(context).iconTheme.color!.withOpacity(0.6);
    Color fillColor =
        widget.fillColor ?? Theme.of(context).bottomAppBarTheme.color!;
    ScrollController scrollController = ScrollController();
    return Padding(
      padding: widget.padding ?? const EdgeInsets.all(0),
      child: Scrollbar(
        thumbVisibility: widget.showScrollBar,
        thickness: 4,
        controller: scrollController,
        child: InkWell(
          onTap: widget.onTap,
          child: Form(
            autovalidateMode: AutovalidateMode.always,
            child: Material(
              color: Colors.transparent,
              elevation: widget.elevation,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                side: !widget.showBorder ? BorderSide.none : BorderSide.none,
              ),
              child: TextFormField(
                clipBehavior: Clip.antiAlias,
                autofocus: false,
                validator: widget.validator,
                focusNode: widget.focusNode,
                textCapitalization: widget.obsecure
                    ? TextCapitalization.none
                    : TextCapitalization.sentences,
                scrollController: scrollController,
                enabled: widget.enabled,
                readOnly: widget.readOnly,
                maxLength: widget.maxLength,
                maxLines: widget.maxLines ?? 1,
                minLines: widget.minLines,
                keyboardType: widget.inputType,
                controller: widget.inputController,
                cursorColor: Theme.of(context).iconTheme.color,
                onChanged: widget.onChange,
                onFieldSubmitted: widget.onSubmitted,

                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: widget.labelText,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  filled: widget.filled,
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: Theme.of(
                      context,
                    ).textTheme.displayMedium!.color!.withOpacity(.5),
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                    fontFamily: AppFonts.primaryFont,
                  ),
                  labelStyle: TextStyle(color: Colors.grey.withOpacity(.75)),
                  fillColor: fillColor,
                  contentPadding: EdgeInsets.only(
                    left: widget.prefix == null ? 10 : 0,
                    right: widget.suffix == null ? 10 : 0,
                    bottom: 4,
                    top: 4,
                  ),
                  suffixIcon: widget.suffix != null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [widget.suffix ?? const SizedBox()],
                        )
                      : (widget.obsecure == true
                            ? GestureDetector(
                                onTap: () {
                                  obsecure = !obsecure;
                                  setState(() {});
                                },
                                child: Icon(
                                  obsecure
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Theme.of(
                                    context,
                                  ).iconTheme.color!.withOpacity(0.5),
                                  size: 15,
                                ),
                              )
                            : null),
                  prefixIcon: widget.prefix != null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [widget.prefix ?? const SizedBox()],
                        )
                      : null,
                ),
                textInputAction: widget.inputAction,
                obscureText: widget.obsecure ? obsecure : false,
                // style: const TextStyle(fontFamily: AppFonts.primaryFont),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
