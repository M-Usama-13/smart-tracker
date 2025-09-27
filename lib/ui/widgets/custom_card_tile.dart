import 'package:dosebuddy/resources/general_imports.dart';

class CustomCardTile extends StatefulWidget {
  const CustomCardTile({
    super.key,
    this.label,
    required this.title,
    this.subtitle,
    this.suffix,
    this.preffix,
    this.bottom,
    this.onTap,
    this.titleSize = 14,
    this.subtitleSize = 12,
    this.titleFontWeight = FontWeight.normal,
    this.subtitleFontWeight = FontWeight.normal,
    this.titleOpacity = 1,
    this.subtitleOpacity = 0.4,
    this.hasBackgroundColor = true,
    this.backgroundColor,
    this.cornerRadius = 10,
    this.borderWidth = 1,
    this.showBorder = false,
    this.dividerVisibility = false,
    this.elevation = 0,
    this.lineThroughTitle = false,
    this.textColor,
  });

  final String title;
  final String? label;
  final String? subtitle;
  final Widget? suffix;
  final Widget? preffix;
  final Widget? bottom;
  final void Function()? onTap;

  final double titleSize;
  final double subtitleSize;
  final FontWeight titleFontWeight;
  final FontWeight subtitleFontWeight;
  final double titleOpacity;
  final double subtitleOpacity;

  final bool hasBackgroundColor;
  final Color? backgroundColor;
  final Color? textColor;
  final double cornerRadius;
  final double borderWidth;
  final bool showBorder;

  final bool dividerVisibility;
  final double elevation;
  final bool lineThroughTitle;

  @override
  State<CustomCardTile> createState() => _CustomCardTileState();
}

class _CustomCardTileState extends State<CustomCardTile> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,

      elevation: widget.elevation,
      child: InkWell(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (widget.preffix != null) ...[widget.preffix!, space(1)],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.label != null) ...[
                          CustomTextWidget(
                            text: widget.label!,
                            fontSize: 12,
                            opacity: 0.3,
                            fontWeight: FontWeight.w500,
                            maxLines: 1,
                            color: widget.textColor,
                          ),
                          space(1),
                        ],
                        CustomTextWidget(
                          text: widget.title.isEmpty ? "Null" : widget.title,
                          fontSize: widget.titleSize,
                          fontWeight: widget.titleFontWeight,
                          opacity: widget.titleOpacity,
                          textDecoration: widget.lineThroughTitle
                              ? TextDecoration.lineThrough
                              : null,
                          maxLines: 1,
                          color: widget.textColor,
                        ),
                        if (widget.subtitle != null) ...[
                          space(1),
                          CustomTextWidget(
                            text: widget.subtitle!,
                            fontSize: widget.subtitleSize,
                            opacity: widget.subtitleOpacity,
                            fontWeight: widget.subtitleFontWeight,
                            maxLines: 1,
                            color: widget.textColor,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.suffix != null) widget.suffix!,
                ],
              ),
              if (widget.bottom != null) ...[
                if (widget.dividerVisibility) const Divider(),
                if (!widget.dividerVisibility) space(1),
                widget.bottom!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    this.label,
    required this.title,
    this.subtitle,
    this.suffix,
    this.font,
    this.preffix,
    this.bottom,
    this.onTap,
    this.titleSize = 14,
    this.subtitleSize = 14,
    this.titleFontWeight = FontWeight.normal,
    this.subtitleFontWeight = FontWeight.normal,
    this.titleOpacity = 1,
    this.subtitleOpacity = 1,
    this.dividerVisibility = false,
  });

  final String title;
  final String? label;
  final String? subtitle;
  final String? font;
  final Widget? suffix;
  final Widget? preffix;
  final Widget? bottom;
  final void Function()? onTap;

  final double titleSize;
  final double subtitleSize;
  final FontWeight titleFontWeight;
  final FontWeight subtitleFontWeight;
  final double titleOpacity;
  final double subtitleOpacity;
  final bool dividerVisibility;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (preffix != null) ...[preffix!, space(1)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (label != null) ...[
                        CustomTextWidget(
                          text: label!,
                          fontSize: 12,
                          opacity: 0.3,
                          fontWeight: FontWeight.w500,
                          maxLines: 1,
                        ),
                        space(1),
                      ],
                      CustomTextWidget(
                        text: title.isEmpty ? "Null" : title,
                        fontSize: titleSize,
                        fontWeight: titleFontWeight,
                        opacity: titleOpacity,
                        maxLines: 1,
                        font: font ?? AppFonts.primaryFont,
                      ),
                      if (subtitle != null) ...[
                        space(1),
                        CustomTextWidget(
                          text: subtitle!,
                          fontSize: subtitleSize,
                          opacity: subtitleOpacity,
                          fontWeight: subtitleFontWeight,
                          maxLines: 1,
                        ),
                      ],
                    ],
                  ),
                ),
                if (suffix != null) suffix!,
              ],
            ),
            if (bottom != null) ...[
              if (dividerVisibility) const Divider(),
              if (!dividerVisibility) space(2),
              bottom!,
            ],
          ],
        ),
      ),
    );
  }
}
