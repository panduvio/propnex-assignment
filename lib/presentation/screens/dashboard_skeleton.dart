import 'package:flutter/material.dart';
import 'package:propnex_assignment/core/constants/app_radius.dart';
import 'package:propnex_assignment/core/constants/app_spacing.dart';
import 'package:propnex_assignment/core/extensions/padding_extension.dart';
import 'package:propnex_assignment/core/themes/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class DashboardSkeleton extends StatelessWidget {
  const DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                width: double.maxFinite,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.round),
                  color: AppColors.white,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.m),
            SizedBox(
              height: 50,
              child: ListView.separated(
                itemCount: 4,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      height: 20,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.card),
                        color: AppColors.white,
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(width: AppSpacing.s),
              ),
            ),
            SizedBox(height: AppSpacing.l),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: 120,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.card),
                        color: AppColors.white,
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(height: AppSpacing.m),
                itemCount: 8,
              ),
            ),
          ],
        ).paddingAll(AppSpacing.xl),
      ),
    );
  }
}
