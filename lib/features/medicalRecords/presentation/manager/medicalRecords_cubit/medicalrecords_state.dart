// medical_records.zip/medical_records/presentation/manager/medical_records_cubit/medical_records_state.dart
import 'package:hospital_app/features/medicalRecords/domain/entity/medical_record_entity.dart';

abstract class MedicalRecordsState {}

class MedicalRecordsInitial extends MedicalRecordsState {}

class MedicalRecordsLoading extends MedicalRecordsState {}

class MedicalRecordsLoaded extends MedicalRecordsState {
  final List<MedicalRecordEntity> medicalRecords;
  MedicalRecordsLoaded(this.medicalRecords);
}

class MedicalRecordsError extends MedicalRecordsState {
  final String message;
  MedicalRecordsError(this.message);
}

class MedicalRecordsEmpty extends MedicalRecordsState {}
