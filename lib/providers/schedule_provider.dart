import 'package:dosebuddy/resources/general_imports.dart';

class ScheduleProvider extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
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

      final schedulesSnapshot = await firestore
          .collection('schedules')
          .where('deviceId', isEqualTo: deviceId)
          .orderBy('scheduleDateTime', descending: true)
          .get();

      schedules = schedulesSnapshot.docs
          .map((doc) => ScheduleModel.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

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
      if (deviceId == null) {
        AppUtils.showToast('Device not found!');
        setLoading(false);
        return false;
      }

      final docRef = await firestore.collection('schedules').add({
        'deviceId': deviceId,
        'numberOfDoses': numberOfDoses,
        'scheduleDateTime': Timestamp.fromDate(scheduleDateTime),
        'isCompleted': false,
      });

      final newSchedule = ScheduleModel(
        id: docRef.id,
        deviceId: deviceId,
        numberOfDoses: numberOfDoses,
        scheduleDateTime: scheduleDateTime,
      );

      schedules.insert(0, newSchedule);
      setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      setLoading(false);
      AppUtils.showToast('Failed to add schedule');
      return false;
    }
  }

  Future<bool> markScheduleAsCompleted(String scheduleId) async {
    try {
      setLoading(true);
      await firestore.collection('schedules').doc(scheduleId).update({
        'isCompleted': true,
      });

      final index = schedules.indexWhere(
        (schedule) => schedule.id == scheduleId,
      );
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

  Future<bool> deleteSchedule(String scheduleId) async {
    try {
      setLoading(true);
      await firestore.collection('schedules').doc(scheduleId).delete();

      schedules.removeWhere((schedule) => schedule.id == scheduleId);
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
        .where(
          (schedule) =>
              schedule.scheduleDateTime.isAfter(today) &&
              schedule.scheduleDateTime.isBefore(tomorrow),
        )
        .toList();
  }

  List<ScheduleModel> getUpcomingSchedules() {
    final now = DateTime.now();
    return schedules
        .where(
          (schedule) =>
              schedule.scheduleDateTime.isAfter(now) && !schedule.isCompleted,
        )
        .toList();
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
