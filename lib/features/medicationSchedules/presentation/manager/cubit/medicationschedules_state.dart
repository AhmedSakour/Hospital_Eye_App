// medication_schedules.zip/medication_schedules/presentation/manager/medication_schedules_cubit/medication_schedules_state.dart
import 'package:hospital_app/features/medicationSchedules/domain/entities/medication_schedules_entity.dart';

abstract class MedicationSchedulesState {}

class MedicationSchedulesInitial extends MedicationSchedulesState {}

class MedicationSchedulesLoading extends MedicationSchedulesState {}

class MedicationSchedulesLoaded extends MedicationSchedulesState {
  final List<MedicationSchedulesEntity> medicationSchedules;
  MedicationSchedulesLoaded(this.medicationSchedules);
}

class MedicationSchedulesError extends MedicationSchedulesState {
  final String message;
  MedicationSchedulesError(this.message);
}

class MedicationSchedulesEmpty extends MedicationSchedulesState {}
