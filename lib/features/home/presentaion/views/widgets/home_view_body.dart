import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/home/presentaion/views/widgets/dash_board_grid.dart';
import 'package:hospital_app/features/home/presentaion/views/widgets/dash_board_items.dart';
import 'package:hospital_app/features/home/presentaion/views/widgets/welcome_section.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final String patientFirstName =
        globalss.firstName.isNotEmpty ? globalss.firstName : 'مريضنا';

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lightBlue, AppColors.lightSky],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WelcomeSection(patientFirstName: patientFirstName),
            const SizedBox(height: 20),
            DashboardGrid(items: dashboardItems),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
