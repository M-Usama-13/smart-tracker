import 'package:dosebuddy/resources/general_imports.dart';

class AppAuthProvider extends ChangeNotifier {
  bool isLoading = false;

  login(String deviceId, String passcode) async {
    try {
      setLoading(true);
      final firestore = FirebaseFirestore.instance;
      final userDoc = await firestore.collection('users').doc(deviceId).get();

      if (!userDoc.exists) {
        AppUtils.showToast("Device not registered!");
        setLoading(false);
        return false;
      }

      final userData = userDoc.data() as Map<String, dynamic>;
      if (userData['passcode'] != passcode) {
        AppUtils.showToast("Invalid passcode!");
        setLoading(false);
        return false;
      }
      await SP.setDeviceId(deviceId);
      await SP.setIsLoggedIn(true);

      setLoading(false);
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast("Something went wrong!");
      return false;
    }
  }

  setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
