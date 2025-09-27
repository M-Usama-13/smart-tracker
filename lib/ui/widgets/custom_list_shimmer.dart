import 'package:dosebuddy/resources/general_imports.dart';

class CustomListShimmer extends StatelessWidget {
  const CustomListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          5,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Shimmer.fromColors(
              baseColor: Theme.of(context).cardTheme.color ?? AppColors.primary,
              highlightColor:
                  Theme.of(context).iconTheme.color?.withValues(alpha: 0.1) ??
                  AppColors.darkIconInactive,
              child: ListTile(
                tileColor: Theme.of(context).cardTheme.color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    width: 0.5,
                    color:
                        Theme.of(
                          context,
                        ).iconTheme.color?.withValues(alpha: 0.2) ??
                        AppColors.primary,
                  ),
                ),
                title: Container(
                  color: Theme.of(context).cardTheme.color,
                  width: getWidth(context) * 0.7,
                  height: 10,
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      color: Theme.of(context).cardTheme.color,
                      width: getWidth(context) * 0.4,
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomSimpleListShimmer extends StatelessWidget {
  const CustomSimpleListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(
          5,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Shimmer.fromColors(
              baseColor: Theme.of(context).cardTheme.color ?? AppColors.primary,
              highlightColor:
                  Theme.of(context).iconTheme.color?.withValues(alpha: 0.1) ??
                  AppColors.darkIconInactive,
              child: ListTile(
                tileColor: Colors.transparent,
                title: Container(
                  color: Theme.of(context).cardTheme.color,
                  width: getWidth(context) * 0.7,
                  height: 10,
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      color: Theme.of(context).cardTheme.color,
                      width: getWidth(context) * 0.4,
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
