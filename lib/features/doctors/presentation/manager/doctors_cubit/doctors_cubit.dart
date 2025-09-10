import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/doctors/domain/repos/doctors_repos.dart';
import 'package:hospital_app/features/doctors/presentation/manager/doctors_cubit/doctors_state.dart';

class DoctorsCubit extends Cubit<DoctorsState> {
  DoctorsCubit(this.doctorsRepos) : super(DoctorsInitial());

  final DoctorsRepos doctorsRepos;

  Future<void> fetchDoctors() async {
    emit(DoctorsLoading());
    try {
      final result = await doctorsRepos.getDoctors();
      result.fold(
        (left) {
          emit(DoctorsError(left.errorMessage));
        },
        (right) {
          if (right.isEmpty) {
            emit(DoctorsEmpty());
          } else {
            emit(DoctorsLoaded(right));
          }
        },
      );
    } catch (e) {
      emit(DoctorsError('فشل في تحميل البيانات: $e'));
    }
  }
}
