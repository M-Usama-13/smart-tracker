import 'package:flutter/material.dart';
import 'package:dosebuddy/resources/general_imports.dart';

class CustomTextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final int? maxLines;
  final int? minLines;
  final TextOverflow overFlow;
  final FontWeight fontWeight;
  final double opacity;
  final TextAlign? align;
  final Color? color;
  final TextDecoration? textDecoration;
  final bool normalText;
  final double height;
  final String font;
  final VoidCallback? onPressed;
  final bool autoAlign;

  const CustomTextWidget({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.align,
    this.overFlow = TextOverflow.ellipsis,
    this.opacity = 1,
    this.color,
    this.maxLines,
    this.minLines,
    this.fontWeight = FontWeight.normal,
    this.textDecoration,
    this.normalText = false,
    this.height = 1.2,
    this.font = AppFonts.primaryFont,
    this.autoAlign = true,
    this.onPressed,
  });

  TextAlign getComputedAlignment() {
    if (!autoAlign) return align ?? TextAlign.start;

    final bool isRtl = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]',
    ).hasMatch(text);
    return isRtl ? TextAlign.right : TextAlign.left;
  }

  TextDirection getComputedTextDirection() {
    final bool isRtl = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]',
    ).hasMatch(text);
    return isRtl ? TextDirection.rtl : TextDirection.ltr;
  }

  @override
  Widget build(BuildContext context) {
    final textWidget = Text(
      text,
      textAlign: getComputedAlignment(),
      maxLines: maxLines,
      overflow: overFlow,
      style: TextStyle(
        color: (color ?? Theme.of(context).textTheme.displayLarge!.color)
            ?.withAlpha((opacity * 255).toInt()),
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: textDecoration,
        decorationThickness: 4,
        decorationStyle: TextDecorationStyle.solid,
        decorationColor: Theme.of(context).iconTheme.color,
        fontFamily: font,
        height: height,
      ),
    );
    return Directionality(
      textDirection: getComputedTextDirection(),
      child: onPressed == null
          ? textWidget
          : InkWell(onTap: onPressed, child: textWidget),
    );
  }
}
