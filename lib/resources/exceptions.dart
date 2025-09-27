// for SocketException
import 'package:http/http.dart' as http;
import 'package:dosebuddy/resources/general_imports.dart';

Future<String?> handleError(
  dynamic e, {
  String message = "Something went wrong!",
}) async {
  log(e.toString());

  if (e is http.ClientException) {
    AppUtils.showToast("Client error occurred. Please try again.");
    return null;
  } else if (e is SocketException) {
    AppUtils.showToast("Check your internet connection.");
    return null;
  } else if (e is HttpException) {
    AppUtils.showToast("A server error occurred. Please try again.");
    return null;
  } else if (e is TimeoutException) {
    AppUtils.showToast("Request timed out. Please try again.");
    return null;
  } else if (e is FormatException) {
    AppUtils.showToast("Unexpected response format.");
    return null;
  } else if (e is PlatformException) {
    AppUtils.showToast("A platform error occurred.");
    return null;
  } else {
    AppUtils.showToast(message);
    return null;
  }
}
