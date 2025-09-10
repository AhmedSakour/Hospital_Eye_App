import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/features/bookAppointment/domain/entities/book_appointment_entity.dart';
import 'package:hospital_app/features/bookAppointment/domain/repos/book_appointment_repo.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_state.dart';
import 'package:hospital_app/features/doctors/domain/repos/doctors_repos.dart';
import 'package:intl/intl.dart';

class BookAppointmentCubit extends Cubit<BookAppointmentState> {
  final BookAppointmentRepo repo;
  final DoctorsRepos doctorRepo;

  BookAppointmentCubit(
    this.repo,
    this.doctorRepo,
  ) : super(BookAppointmentInitial());
  BookAppointmentEntity? bookAppointmentEntity;

  void fetchDoctors() async {
    emit(BookAppointmentLoading());
    final result = await doctorRepo.getDoctors();

    result.fold(
      (failure) => emit(BookAppointmentError(failure.errorMessage)),
      (doctors) {
        if (doctors.isNotEmpty) {
          bookAppointmentEntity = BookAppointmentEntity(
            doctorName: null,
            appointmentDateTime: null,
            appointmentTime: null,
            patientId: null,
            doctorId: null,
            appointmentDate: null,
            reasonForVisit: '',
          );
        }
        emit(BookAppointmentLoaded(doctors));
      },
    );
  }

  void setSelectedDoctorId(String? doctorId, String doctorName) {
    bookAppointmentEntity = bookAppointmentEntity?.copyWith(
        doctorId: doctorId, doctorName: doctorName);

    if (state is BookAppointmentLoaded) {
      emit(BookAppointmentLoaded((state as BookAppointmentLoaded).doctors));
    }
  }

  void setSelectedDate(DateTime? date) {
    bookAppointmentEntity =
        bookAppointmentEntity?.copyWith(appointmentDate: date);

    if (state is BookAppointmentLoaded) {
      emit(BookAppointmentLoaded((state as BookAppointmentLoaded).doctors));
    }
  }

  void setSelectedTime(TimeOfDay? time) {
    bookAppointmentEntity =
        bookAppointmentEntity?.copyWith(appointmentTime: time);

    if (state is BookAppointmentLoaded) {
      emit(BookAppointmentLoaded((state as BookAppointmentLoaded).doctors));
    }
  }

  String errorMessage = '';

  Future<void> submitAppointment({required String reasonForVisit}) async {
    final currentState = state;

    if (bookAppointmentEntity?.doctorId == null ||
        bookAppointmentEntity!.doctorId!.isEmpty) {
      emit(BookAppointmentSubmissionError("يرجى اختيار طبيب."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }
    if (bookAppointmentEntity?.appointmentDate == null) {
      emit(BookAppointmentSubmissionError("يرجى اختيار تاريخ الموعد."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }
    if (bookAppointmentEntity?.appointmentTime == null) {
      emit(BookAppointmentSubmissionError("يرجى اختيار وقت الموعد."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }
    if (reasonForVisit.trim().isEmpty) {
      emit(BookAppointmentSubmissionError("يرجى إدخال سبب الزيارة."));
      await Future.delayed(const Duration(milliseconds: 100));
      emit(currentState);
      return;
    }

    emit(BookAppointmentSubmitting());

    final DateTime fullAppointmentDateTime = DateTime(
      bookAppointmentEntity!.appointmentDate!.year,
      bookAppointmentEntity!.appointmentDate!.month,
      bookAppointmentEntity!.appointmentDate!.day,
      bookAppointmentEntity!.appointmentTime!.hour,
      bookAppointmentEntity!.appointmentTime!.minute,
    );

    final String formattedDateTime =
        DateFormat("yyyy-MM-ddTHH:mm").format(fullAppointmentDateTime);

    final result = await repo.bookAppointment(
      bookAppointmentEntity: BookAppointmentEntity(
          doctorName: bookAppointmentEntity?.doctorName!,
          patientId: globalss.patientId,
          doctorId: bookAppointmentEntity?.doctorId!,
          appointmentDateTime: formattedDateTime,
          reasonForVisit: reasonForVisit),
    );

    result.fold(
      (failure) {
        emit(BookAppointmentSubmissionError(failure.errorMessage));
        emit(currentState);
        return;
      },
      (response) {
        if (response == "success") {
          emit(BookAppointmentSubmissionSuccess("تم حجز موعدك بنجاح."));
          scheduleAppointmentReminder(
              date: fullAppointmentDateTime,
              doctorName: bookAppointmentEntity!.doctorName!);
        } else if (response == "conflict") {
          emit(BookAppointmentSubmissionError(
              "الطبيب مشغول في هذا الوقت. يرجى اختيار وقت آخر."));
        } else {
          emit(BookAppointmentSubmissionError(
              "فشل في حجز موعدك. يرجى المحاولة مرة أخرى."));
        }
      },
    );
  }

  Future<void> scheduleAppointmentReminder(
      {required DateTime date, required String doctorName}) {
    return repo.scheduleAppointmentReminder(date: date, doctorName: doctorName);
  }
}
