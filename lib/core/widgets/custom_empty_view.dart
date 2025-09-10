import 'package:flutter/material.dart';

class CustomEmptyView extends StatelessWidget {
  const CustomEmptyView({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message),
    );
  }
}
