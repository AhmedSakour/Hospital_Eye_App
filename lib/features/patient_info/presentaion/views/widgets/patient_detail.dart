import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;

final List<Map<String, dynamic>> patientDetails = [
  {
    "label": "معرف المريض",
    "value": globalss.patientId,
    "icon": Icons.assignment_ind_outlined
  },
  {
    "label": "معرف المستخدم",
    "value": globalss.userId,
    "icon": Icons.badge_outlined
  },
  {
    "label": "الاسم الأول",
    "value": globalss.firstName,
    "icon": Icons.person_outline
  },
  {
    "label": "الاسم الأخير",
    "value": globalss.lastName,
    "icon": Icons.person_outline
  },
  {
    "label": "تاريخ الميلاد",
    "value": globalss.dateOfBirth,
    "icon": Icons.cake_outlined
  },
  {
    "label": "الجنس",
    "value": globalss.gender,
    "icon": globalss.gender.toLowerCase() == 'male'
        ? Icons.male_outlined
        : globalss.gender.toLowerCase() == 'female'
            ? Icons.female_outlined
            : Icons.transgender_outlined
  },
  {
    "label": "رقم التواصل",
    "value": globalss.contactNumber,
    "icon": Icons.phone_outlined
  },
  {
    "label": "العنوان",
    "value": globalss.address,
    "icon": Icons.location_on_outlined
  },
  {
    "label": "جهة الاتصال في الطوارئ",
    "value": globalss.emergencyContact,
    "icon": Icons.emergency_outlined
  },
  {
    "label": "اسم المستخدم",
    "value": globalss.username,
    "icon": Icons.account_circle_outlined
  },
  {
    "label": "البريد الإلكتروني",
    "value": globalss.email,
    "icon": Icons.email_outlined
  },
  {
    "label": "الدور",
    "value": globalss.role,
    "icon": Icons.supervised_user_circle_outlined
  },
  {
    "label": "نشط",
    "value": globalss.isActive == 'true' ? 'نعم' : 'لا',
    "icon": globalss.isActive == 'true'
        ? Icons.check_circle_outline
        : Icons.cancel_outlined
  },
  {
    "label": "تاريخ الإنشاء",
    "value": globalss.createdAt,
    "icon": Icons.calendar_month_outlined
  },
];
