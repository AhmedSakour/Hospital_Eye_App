// consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_state.dart
import 'package:hospital_app/features/consultations/domain/entities/consultations_entity.dart';

abstract class ConsultationsState {}

class ConsultationsInitial extends ConsultationsState {}

class ConsultationsLoading extends ConsultationsState {}

class ConsultationsLoaded extends ConsultationsState {
  final List<ConsultationsEntity> consultations;
  ConsultationsLoaded(this.consultations);
}

class ConsultationsError extends ConsultationsState {
  final String message;
  ConsultationsError(this.message);
}

class ConsultationsEmpty extends ConsultationsState {}

class AddRatingToConsultationsSuccess extends ConsultationsState {}

class AddRatingToConsultationsFailure extends ConsultationsState {}
