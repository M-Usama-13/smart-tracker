import 'package:dosebuddy/resources/general_imports.dart';

double getHeight(BuildContext context) => MediaQuery.of(context).size.height;
double getWidth(BuildContext context) => MediaQuery.of(context).size.width;

Widget space(double multiplier) =>
    SizedBox(height: 8 * multiplier, width: 8 * multiplier);
Widget spaceW(double multiplier) => SizedBox(width: 8 * multiplier);
Widget spaceH(double multiplier) => SizedBox(height: 8 * multiplier);

EdgeInsets responsiveDialogPadding(BuildContext context) =>
    EdgeInsets.symmetric(
      vertical: isMobile(context) ? 0 : getHeight(context) * 0.1,
      horizontal: isMobile(context) ? 0 : getWidth(context) * 0.3,
    );

EdgeInsets responsiveScreenPadding(BuildContext context) => isMobile(context)
    ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
    : EdgeInsets.symmetric(horizontal: getWidth(context) * 0.3, vertical: 8);

EdgeInsets screenPadding(BuildContext context) => isMobile(context)
    ? const EdgeInsets.symmetric(horizontal: 16)
    : const EdgeInsets.symmetric(horizontal: 16);

EdgeInsets bottomBarPadding(BuildContext context) => isMobile(context)
    ? const EdgeInsets.symmetric(horizontal: 12, vertical: 12)
    : const EdgeInsets.symmetric(horizontal: 16);

bool isMobile(BuildContext context) => getWidth(context) < 650 ? true : false;
bool isDesktop(BuildContext context) => getWidth(context) > 650 ? true : false;
