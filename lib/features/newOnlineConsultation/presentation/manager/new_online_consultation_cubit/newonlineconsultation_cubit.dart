import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/globalss.dart' as global;
import 'package:hospital_app/features/doctors/domain/repos/doctors_repos.dart';
import 'package:hospital_app/features/newOnlineConsultation/domain/entity/new_online_consultation_entity.dart';
import 'package:hospital_app/features/newOnlineConsultation/domain/repos/new_online_consultation_repo.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_state.dart';

class NewOnlineConsultationCubit extends Cubit<NewOnlineConsultationState> {
  final NewOnlineConsultationRepo _repo;
  final DoctorsRepos doctorRepo;

  NewOnlineConsultationCubit(this._repo, this.doctorRepo)
      : super(NewOnlineConsultationInitial());
  NewOnlineConsultationEntity? newOnlineConsultationEntity;
  void fetchDoctors() async {
    emit(NewOnlineConsultationLoading());
    final result = await doctorRepo.getDoctors();

    result.fold(
      (failure) => emit(NewOnlineConsultationError(failure.errorMessage)),
      (doctors) {
        if (doctors.isNotEmpty) {
          newOnlineConsultationEntity = NewOnlineConsultationEntity(
              patientId: null, doctorId: null, questionText: null);
        }
        emit(NewOnlineConsultationLoaded(doctors));
      },
    );
  }

  void setSelectDoctor(String? doctorId) {
    newOnlineConsultationEntity = newOnlineConsultationEntity?.copyWith(
      doctorId: doctorId,
      questionText: newOnlineConsultationEntity?.questionText,
      patientId: global.patientId,
    );

    if (state is NewOnlineConsultationLoaded) {
      emit(NewOnlineConsultationLoaded(
          (state as NewOnlineConsultationLoaded).doctors));
    }
  }

  void setQuestion(String? question) {
    newOnlineConsultationEntity = newOnlineConsultationEntity?.copyWith(
      questionText: question,
      patientId: global.patientId,
      doctorId: newOnlineConsultationEntity?.doctorId,
    );

    if (state is NewOnlineConsultationLoaded) {
      emit(NewOnlineConsultationLoaded(
          (state as NewOnlineConsultationLoaded).doctors));
    }
  }

  void submitConsultation(String questionText) async {
    final currentState = state;

    if (newOnlineConsultationEntity?.doctorId == null ||
        newOnlineConsultationEntity!.doctorId!.isEmpty) {
      emit(NewOnlineConsultationSubmissionError("يرجى اختيار طبيب."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }
    if (newOnlineConsultationEntity?.questionText == null) {
      emit(NewOnlineConsultationSubmissionError("يرجى كتابة السؤال."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }

    emit(NewOnlineConsultationSubmitting());

    final result = await _repo.submitConsultation(
      newOnlineConsultationEntity: NewOnlineConsultationEntity(
        patientId: newOnlineConsultationEntity?.patientId,
        doctorId: newOnlineConsultationEntity?.doctorId,
        questionText: newOnlineConsultationEntity?.questionText,
      ),
    );

    result.fold(
      (failure) {
        emit(NewOnlineConsultationSubmissionError(failure.errorMessage));
        emit(currentState);
        return;
      },
      (response) {
        if (response == "success") {
          emit(NewOnlineConsultationSubmissionSuccess(
              "تم إرسال الاستشارة بنجاح."));
        } else {
          emit(NewOnlineConsultationSubmissionError(
              "فشل في إرسال الاستشارة. يرجى المحاولة مرة أخرى."));
        }
      },
    );
  }
}
