import 'package:flutter/material.dart';
import 'package:dosebuddy/resources/general_imports.dart';

class CustomIconButton extends StatelessWidget {
  IconData? iconData;
  String? svgName;
  void Function()? onTap;
  double iconSize;

  Color? color;
  EdgeInsets padding;
  double opacity;
  CustomIconButton({
    required this.onTap,
    this.iconData,
    this.svgName,
    this.iconSize = 20,
    this.color,
    this.padding = const EdgeInsets.all(8),
    this.opacity = 1,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.grey.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: padding,
          child: svgName != null
              ? CustomSVGPicture(
                  svgName: svgName!,
                  size: iconSize,
                  color:
                      color?.withValues(alpha: opacity) ??
                      Theme.of(
                        context,
                      ).iconTheme.color?.withValues(alpha: opacity),
                )
              : Icon(
                  iconData,
                  size: iconSize,
                  color:
                      color?.withValues(alpha: opacity) ??
                      Theme.of(
                        context,
                      ).iconTheme.color?.withValues(alpha: opacity),
                ),
        ),
      ),
    );
  }
}
