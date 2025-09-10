import 'package:bloc/bloc.dart';
import 'package:hospital_app/features/medicalRecords/domain/repos/medical_records_repo.dart';
import 'package:hospital_app/features/medicalRecords/presentation/manager/medicalRecords_cubit/medicalrecords_state.dart';

class MedicalRecordsCubit extends Cubit<MedicalRecordsState> {
  final MedicalRecordsRepo repo;

  MedicalRecordsCubit(this.repo) : super(MedicalRecordsInitial());

  void fetchMedicalRecords() async {
    emit(MedicalRecordsLoading());
    try {
      final result = await repo.getMedicalRecords();
      result.fold(
        (left) => emit(MedicalRecordsError(left.errorMessage)),
        (right) => right.isEmpty
            ? emit(MedicalRecordsEmpty())
            : emit(MedicalRecordsLoaded(right)),
      );
    } catch (e) {
      emit(MedicalRecordsError(e.toString()));
    }
  }
}
