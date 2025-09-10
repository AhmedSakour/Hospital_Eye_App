import 'package:flutter/material.dart';
import 'package:hospital_app/features/home/domain/entity/dashboard_item_entity.dart';
import 'package:hospital_app/features/home/presentaion/views/widgets/dash_board_card.dart';

class DashboardGrid extends StatelessWidget {
  final List<DashboardItemEntity> items;

  const DashboardGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.9,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return DashboardCard(
          dashboardItemEntity: items[index],
          onTap: () {
            Navigator.pushNamed(context, item.page);
          },
        );
      },
    );
  }
}
