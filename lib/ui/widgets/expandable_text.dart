import 'package:dosebuddy/resources/general_imports.dart';

class CustomExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;
  final String expandLable;
  final String collapseLable;

  const CustomExpandableText({
    super.key,
    required this.text,
    required this.maxLines,
    this.expandLable = "more",
    this.collapseLable = "less",
  });

  @override
  CustomExpandableTextState createState() => CustomExpandableTextState();
}

class CustomExpandableTextState extends State<CustomExpandableText> {
  bool isExpanded = false;
  bool isTextOverflowed = false;

  @override
  Widget build(BuildContext context) {
    final textPainter = TextPainter(
      text: TextSpan(text: widget.text, style: const TextStyle(fontSize: 16)),
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: MediaQuery.of(context).size.width);

    isTextOverflowed = textPainter.didExceedMaxLines;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextWidget(
          text: widget.text,
          maxLines: isExpanded ? null : widget.maxLines,
          overFlow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          opacity: 0.8,
        ),
        if (isTextOverflowed) ...[
          space(0.5),
          Align(
            alignment: Alignment.bottomRight,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: CustomTextWidget(
                  text: isExpanded ? widget.collapseLable : widget.expandLable,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
