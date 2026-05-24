import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:propnex_assignment/core/constants/app_radius.dart';
import 'package:propnex_assignment/core/constants/app_spacing.dart';
import 'package:propnex_assignment/core/extensions/theme_extension.dart';
import 'package:propnex_assignment/core/themes/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String image;
  final String price;
  final String brand;
  const ProductCard({
    required this.title,
    required this.image,
    required this.price,
    required this.brand,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.all(AppSpacing.s),
      height: 100,
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.card),
        color: context.colors.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            clipBehavior: Clip.hardEdge,
            child: image.isNotEmpty
                ? Image.network(image, fit: BoxFit.fitWidth)
                : SizedBox(),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: screen.width * 0.3,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(brand, style: AppTextStyles.bodySmall),
            ],
          ),
          HeroIcon(HeroIcons.arrowRightCircle),
        ],
      ),
    );
  }
}
