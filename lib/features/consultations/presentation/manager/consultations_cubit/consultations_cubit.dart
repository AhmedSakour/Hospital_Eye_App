// consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_rating_entity.dart';
import 'package:hospital_app/features/consultations/domain/repos/consultations_repo.dart';

import 'consultations_state.dart';

class ConsultationsCubit extends Cubit<ConsultationsState> {
  final ConsultationsRepo repo;

  ConsultationsCubit(this.repo) : super(ConsultationsInitial());

  void fetchConsultations() async {
    emit(ConsultationsLoading());
    try {
      final result = await repo.getConsultations();
      result.fold(
        (left) => emit(ConsultationsError(left.errorMessage)),
        (right) => right.isEmpty
            ? emit(ConsultationsEmpty())
            : emit(ConsultationsLoaded(right)),
      );
    } catch (e) {
      emit(ConsultationsError(e.toString()));
    }
  }

  Future<void> addRatingToConsultations(
      ConsultationsRatingEntity entity) async {
    final result = await repo.addRatingToConsultations(entity);
    result.fold((l) => emit(AddRatingToConsultationsFailure()),
        (r) => emit(AddRatingToConsultationsSuccess()));
  }
}
