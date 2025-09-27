import 'package:dosebuddy/resources/general_imports.dart';

class RoundedBackButton extends StatelessWidget {
  bool onlyIcon;
  RoundedBackButton({super.key, this.onlyIcon = false});

  @override
  Widget build(BuildContext context) {
    return !onlyIcon
        ? Padding(
            padding: const EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Theme.of(context).cardTheme.color,
                child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  splashRadius: 20,
                  icon: Center(
                    child: FittedBox(
                      child: Icon(
                        Icons.arrow_back,
                        size: 24,
                        color: Theme.of(context).iconTheme.color,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        : IconButton(
            onPressed: () {
              Get.back();
            },
            splashRadius: 20,
            // color: Theme.of(context).cardTheme.color,
            icon: Center(
              child: FittedBox(
                child: Icon(
                  Icons.arrow_back,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                  size: 20,
                ),
              ),
            ),
          );
  }
}
