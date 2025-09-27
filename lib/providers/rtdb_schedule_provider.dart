import 'package:dosebuddy/resources/general_imports.dart';
import 'package:firebase_database/firebase_database.dart';

class RTDBScheduleProvider extends ChangeNotifier {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();
  bool isLoading = false;
  List<ScheduleModel> schedules = [];
  Future<void> getSchedules() async {
    try {
      setLoading(true);
      final deviceId = SP.getDeviceId();
      if (deviceId == null) {
        AppUtils.showToast('Device not found!');
        setLoading(false);
        return;
      }

      final snapshot = await _db.child("devices/$deviceId/schedules").get();
      if (!snapshot.exists) {
        schedules = [];
      } else {
        final data = Map<String, dynamic>.from(snapshot.value as Map);
        schedules = data.entries.map((entry) {
          final map = Map<String, dynamic>.from(entry.value as Map);
          return ScheduleModel.fromMap({
            ...map,
            'id': entry.key,
          });
        }).toList()
          ..sort((a, b) => b.scheduleDateTime.compareTo(a.scheduleDateTime));
      }

      setLoading(false);
      notifyListeners();
    } catch (e) {
      setLoading(false);
      AppUtils.showToast('Failed to load schedules');
    }
  }

  Future<bool> addSchedule({
    required int numberOfDoses,
    required DateTime scheduleDateTime,
  }) async {
    try {
      setLoading(true);
      final deviceId = SP.getDeviceId();
      print("deviceId: $deviceId");
      if (deviceId == null) {
        AppUtils.showToast('Device not found!');
        setLoading(false);
        return false;
      }

      final scheduleId = _db.child("devices/$deviceId/schedules").push().key;
      print("scheduleId: $scheduleId");
      if (scheduleId == null) throw Exception("Failed to generate ID");

      final newSchedule = ScheduleModel(
        id: scheduleId,
        deviceId: deviceId,
        numberOfDoses: numberOfDoses,
        scheduleDateTime: scheduleDateTime,
      );
      print("newSchedule: ${newSchedule.scheduleDateTime}");

      await _db
          .child("devices/$deviceId/schedules/$scheduleId")
          .set(newSchedule.toMap());

      schedules.insert(0, newSchedule);
      setLoading(false);
      print("success");
      notifyListeners();
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast('Failed to add schedule');
      return false;
    }
  }

  Future<bool> markScheduleAsCompleted(String deviceId, String scheduleId) async {
    try {
      setLoading(true);
      await _db
          .child("devices/$deviceId/schedules/$scheduleId")
          .update({'isCompleted': true});

      final index = schedules.indexWhere((s) => s.id == scheduleId);
      if (index != -1) {
        schedules[index] = schedules[index].copyWith(isCompleted: true);
        notifyListeners();
      }

      setLoading(false);
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast('Failed to mark schedule as completed');
      return false;
    }
  }

  Future<bool> deleteSchedule(String deviceId, String scheduleId) async {
    try {
      setLoading(true);
      await _db.child("devices/$deviceId/schedules/$scheduleId").remove();

      schedules.removeWhere((s) => s.id == scheduleId);
      setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast('Failed to delete schedule');
      return false;
    }
  }

  List<ScheduleModel> getTodaySchedules() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return schedules
        .where((s) =>
    s.scheduleDateTime.isAfter(today) &&
        s.scheduleDateTime.isBefore(tomorrow))
        .toList();
  }

  List<ScheduleModel> getUpcomingSchedules() {
    final now = DateTime.now();
    return schedules
        .where((s) => s.scheduleDateTime.isAfter(now) && !s.isCompleted)
        .toList();
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
