import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/home/domain/entity/dashboard_item_entity.dart';

class DashboardCard extends StatelessWidget {
  final DashboardItemEntity dashboardItemEntity;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.onTap,
    required this.dashboardItemEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        splashColor: AppColors.lightBlue,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                dashboardItemEntity.icon,
                size: 60,
                color: AppColors.blueColor,
              ),
              const SizedBox(height: 12),
              Text(
                dashboardItemEntity.title,
                textAlign: TextAlign.center,
                style: AppStyles.semiBold17,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
