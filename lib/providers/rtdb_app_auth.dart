import 'package:dosebuddy/resources/general_imports.dart';
import 'package:firebase_database/firebase_database.dart';

class RTDBAppAuthProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<bool> login(String deviceId, String passcode) async {
    try {
      setLoading(true);

      final dbRef = FirebaseDatabase.instance.ref("devices/$deviceId");
      final snapshot = await dbRef.get();
      print("dbRef: $dbRef");

      if (!snapshot.exists) {
        // Device not registered → create it
        await dbRef.set({
          'passcode': passcode,
          'createdAt': ServerValue.timestamp,
        });

        // Save device locally
        await SP.setDeviceId(deviceId);
        await SP.setIsLoggedIn(true);

        AppUtils.showToast("Device registered and logged in successfully!");
        setLoading(false);
        return true;
      }

      // Device exists → check passcode
      final userData = Map<String, dynamic>.from(snapshot.value as Map);

      if (userData['passcode'] != passcode) {
        AppUtils.showToast("Invalid passcode!");
        setLoading(false);
        return false;
      }

      // Save device locally
      await SP.setDeviceId(deviceId);
      await SP.setIsLoggedIn(true);

      setLoading(false);
      print("Login successful");
      print(userData);
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast("Something went wrong!");
      debugPrint("Auth error: $e");
      return false;
    }
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
