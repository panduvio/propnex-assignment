import 'package:flutter/material.dart';
import 'package:propnex_assignment/core/themes/app_colors.dart';

class CustomLoading extends StatelessWidget {
  final bool isLoading;

  const CustomLoading({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    if (!isLoading) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.yankeesBlue.withAlpha(100),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}
