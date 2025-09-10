// online_consultations.zip/online_consultations/presentation/manager/online_consultations_cubit/online_consultations_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/onlineConsultations/domain/repos/online_consultations_repo.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/manager/cubit/onlineconsultations_state.dart';

class OnlineConsultationsCubit extends Cubit<OnlineConsultationsState> {
  final OnlineConsultationsRepo repo;

  OnlineConsultationsCubit(this.repo) : super(OnlineConsultationsInitial());

  void fetchOnlineConsultations() async {
    emit(OnlineConsultationsLoading());
    try {
      final result = await repo.getOnlineConsultations();
      result.fold(
        (left) => emit(OnlineConsultationsError(left.errorMessage)),
        (right) => right.isEmpty
            ? emit(OnlineConsultationsEmpty())
            : emit(OnlineConsultationsLoaded(right)),
      );
    } catch (e) {
      emit(OnlineConsultationsError(e.toString()));
    }
  }
}
