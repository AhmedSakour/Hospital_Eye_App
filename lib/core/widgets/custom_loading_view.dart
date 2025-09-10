import 'package:flutter/material.dart';
import 'package:hospital_app/core/widgets/loading_item.dart';

class CustomLoadingView extends StatelessWidget {
  const CustomLoadingView({
    super.key,
    required this.height,
  });
  final double height;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: 10,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: LoadingItem(
            height: height,
          ),
        );
      },
    );
  }
}
