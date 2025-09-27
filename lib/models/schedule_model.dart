import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleModel {
  final String id;
  final String deviceId;
  final int numberOfDoses;
  final DateTime scheduleDateTime;
  final bool isCompleted;

  ScheduleModel({
    required this.id,
    required this.deviceId,
    required this.numberOfDoses,
    required this.scheduleDateTime,
    this.isCompleted = false,
  });

  // Convert Schedule object to a Map
  // Map<String, dynamic> toMap() {
  //   return {
  //     'id': id,
  //     'deviceId': deviceId,
  //     'numberOfDoses': numberOfDoses,
  //     'scheduleDateTime': Timestamp.fromDate(scheduleDateTime),
  //     'isCompleted': isCompleted,
  //   };
  // }
  /// for firebase realtime DB
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'deviceId': deviceId,
      'numberOfDoses': numberOfDoses,
      'scheduleDateTime': scheduleDateTime.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  // Create Schedule object from a Map
  factory ScheduleModel.fromMap(Map<String, dynamic> map) {
    return ScheduleModel(
      id: map['id'] ?? '',
      deviceId: map['deviceId'] ?? '',
      numberOfDoses: map['numberOfDoses'] as int ?? 0,
      scheduleDateTime: map['scheduleDateTime'] is String
          ? DateTime.parse(map['scheduleDateTime'])
          : map['scheduleDateTime'] as DateTime,
      isCompleted: map['isCompleted'] ?? false,
    );
  }



  // Create a copy of Schedule with given fields replaced
  ScheduleModel copyWith({
    String? id,
    String? deviceId,
    int? numberOfDoses,
    DateTime? scheduleDateTime,
    bool? isCompleted,
  }) {
    return ScheduleModel(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      numberOfDoses: numberOfDoses ?? this.numberOfDoses,
      scheduleDateTime: scheduleDateTime ?? this.scheduleDateTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
