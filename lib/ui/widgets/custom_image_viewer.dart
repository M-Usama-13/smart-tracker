import 'package:dosebuddy/resources/general_imports.dart';

class CustomImageViewer extends StatelessWidget {
  const CustomImageViewer({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.pathsList,
  });

  final String? imageUrl;
  final File? imageFile;
  final List<String>? pathsList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          InteractiveViewer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: getWidth(context)),
                if (imageUrl != null)
                  Expanded(
                    child: CustomNetworkImage(
                      url: imageUrl!,
                      fit: BoxFit.contain,
                    ),
                  ),
                if (imageFile != null)
                  Expanded(
                    child: kIsWeb
                        ? Image.network(
                            imageFile!.path,
                            errorBuilder: ((context, error, stackTrace) {
                              return Center(
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(AppBranding.logo),
                                ),
                              );
                            }),
                            fit: BoxFit.contain,
                          )
                        : Image.file(
                            imageFile!,
                            errorBuilder: ((context, error, stackTrace) {
                              return const Center(
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(
                                    "assets/applogo.png",
                                  ),
                                ),
                              );
                            }),
                            fit: BoxFit.contain,
                          ),
                  ),
              ],
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: RoundedBackButton(),
            ),
          ),
        ],
      ),
    );
  }
}
