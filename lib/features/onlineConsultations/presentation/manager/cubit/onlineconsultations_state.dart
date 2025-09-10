// online_consultations.zip/online_consultations/presentation/manager/online_consultations_cubit/online_consultations_state.dart
import 'package:hospital_app/features/onlineConsultations/domain/entities/online_consultations_entity.dart';

abstract class OnlineConsultationsState {}

class OnlineConsultationsInitial extends OnlineConsultationsState {}

class OnlineConsultationsLoading extends OnlineConsultationsState {}

class OnlineConsultationsLoaded extends OnlineConsultationsState {
  final List<OnlineconsultationsEntity> onlineConsultations;
  OnlineConsultationsLoaded(this.onlineConsultations);
}

class OnlineConsultationsError extends OnlineConsultationsState {
  final String message;
  OnlineConsultationsError(this.message);
}

class OnlineConsultationsEmpty extends OnlineConsultationsState {}
