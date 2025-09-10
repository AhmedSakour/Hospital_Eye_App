// medication_schedules.zip/medication_schedules/presentation/manager/medication_schedules_cubit/medication_schedules_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/medicationSchedules/domain/repos/medication_schedules_repo.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/manager/cubit/medicationschedules_state.dart';

class MedicationSchedulesCubit extends Cubit<MedicationSchedulesState> {
  final MedicationSchedulesRepo repo;

  MedicationSchedulesCubit(this.repo) : super(MedicationSchedulesInitial());

  void fetchMedicationSchedules() async {
    emit(MedicationSchedulesLoading());
    try {
      final result = await repo.getMedicationSchedules();
      result.fold(
        (left) => emit(MedicationSchedulesError(left.errorMessage)),
        (right) => right.isEmpty
            ? emit(MedicationSchedulesEmpty())
            : emit(MedicationSchedulesLoaded(right)),
      );
    } catch (e) {
      emit(MedicationSchedulesError(e.toString()));
    }
  }
}
