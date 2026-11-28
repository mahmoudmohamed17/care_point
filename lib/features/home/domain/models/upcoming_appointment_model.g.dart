// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upcoming_appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpcomingAppointmentModel _$UpcomingAppointmentModelFromJson(
  Map<String, dynamic> json,
) => UpcomingAppointmentModel(
  id: json['id'] as String,
  doctorId: json['doctor_id'] as String,
  doctorName: json['doctor_name'] as String,
  specialty: json['specialty'] as String,
  location: json['location'] as String,
  startTime: DateTime.parse(json['start_time'] as String),
  endTime: DateTime.parse(json['end_time'] as String),
  status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$UpcomingAppointmentModelToJson(
  UpcomingAppointmentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'doctor_id': instance.doctorId,
  'doctor_name': instance.doctorName,
  'specialty': instance.specialty,
  'location': instance.location,
  'start_time': instance.startTime.toIso8601String(),
  'end_time': instance.endTime.toIso8601String(),
  'status': _$AppointmentStatusEnumMap[instance.status]!,
  'created_at': instance.createdAt.toIso8601String(),
};

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.pending: 'pending',
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.cancelled: 'cancelled',
  AppointmentStatus.completed: 'completed',
};
