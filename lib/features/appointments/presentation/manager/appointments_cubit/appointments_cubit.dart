import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/appointments/domain/repos/appointments_repos.dart';

import 'appointments_state.dart';

class AppointmentsCubit extends Cubit<AppointmentsState> {
  final AppointmentsRepo repo;

  AppointmentsCubit(this.repo) : super(AppointmentsInitial());

  void fetchAppointments() async {
    emit(AppointmentsLoading());
    try {
      final result = await repo.getAppointments();
      result.fold(
        (left) => emit(AppointmentsError(left.errorMessage)),
        (right) => emit(AppointmentsLoaded(right)),
      );
    } catch (e) {
      emit(AppointmentsError(e.toString()));
    }
  }
}
