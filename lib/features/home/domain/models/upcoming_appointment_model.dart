import 'package:json_annotation/json_annotation.dart';

part 'upcoming_appointment_model.g.dart';

enum AppointmentStatus { pending, confirmed, cancelled, completed }

@JsonSerializable()
class UpcomingAppointmentModel {
  final String id;
  @JsonKey(name: 'doctor_id')
  final String doctorId;
  @JsonKey(name: 'doctor_name')
  final String doctorName;
  final String specialty;
  final String location;
  @JsonKey(name: 'start_time')
  final DateTime startTime;
  @JsonKey(name: 'end_time')
  final DateTime endTime;
  final AppointmentStatus status;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  const UpcomingAppointmentModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.location,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.createdAt,
  });

  factory UpcomingAppointmentModel.fromJson(Map<String, dynamic> json) => _$UpcomingAppointmentModelFromJson(json);
  Map<String, dynamic> toJson() => _$UpcomingAppointmentModelToJson(this);
}
