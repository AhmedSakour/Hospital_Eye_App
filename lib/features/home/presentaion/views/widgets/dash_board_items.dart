import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/features/home/domain/entity/dashboard_item_entity.dart';

final List<DashboardItemEntity> dashboardItems = [
  const DashboardItemEntity(
    title: 'معلوماتي الشخصية',
    icon: Icons.person_outline,
    page: AppRoutes.patientInfo,
  ),
  const DashboardItemEntity(
    title: 'الأطباء',
    icon: Icons.local_hospital_outlined,
    page: AppRoutes.doctors,
  ),
  const DashboardItemEntity(
    title: 'مواعيدي',
    icon: Icons.calendar_today_outlined,
    page: AppRoutes.appointments,
  ),
  const DashboardItemEntity(
    title: 'الاستشارات',
    icon: Icons.chat_bubble_outline,
    page: AppRoutes.consultations,
  ),
  const DashboardItemEntity(
    title: 'السجل الطبي',
    icon: Icons.medical_information_outlined,
    page: AppRoutes.medicalRecords,
  ),
  const DashboardItemEntity(
    title: 'مواعيد الأدوية',
    icon: Icons.schedule_outlined,
    page: AppRoutes.medicationSchedules,
  ),
  const DashboardItemEntity(
    title: 'الاستشارات عبر الإنترنت',
    icon: Icons.video_call_outlined,
    page: AppRoutes.onlineConsultation,
  ),
  const DashboardItemEntity(
    title: 'الفواتير',
    icon: Icons.receipt_outlined,
    page: AppRoutes.invoices,
  ),
  const DashboardItemEntity(
    title: 'استشارة جديدة',
    icon: Icons.add_circle_outline,
    page: AppRoutes.newOnlineConsultation,
  ),
  const DashboardItemEntity(
    title: 'حجز موعد جديد',
    icon: Icons.event_note_outlined,
    page: AppRoutes.bookAppointment,
  ),
  const DashboardItemEntity(
    title: 'محادثة الذكاء الاصطناعي',
    icon: Icons.smart_toy_outlined,
    page: AppRoutes.chatWebView,
  ),
];
