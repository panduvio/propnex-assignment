import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:propnex_assignment/core/constants/app_radius.dart';
import 'package:propnex_assignment/core/constants/app_spacing.dart';
import 'package:propnex_assignment/core/extensions/alignment_extension.dart';
import 'package:propnex_assignment/core/extensions/padding_extension.dart';
import 'package:propnex_assignment/core/themes/app_colors.dart';
import 'package:propnex_assignment/core/themes/app_text_styles.dart';
import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/presentation/provider/product_provider.dart';
import 'package:propnex_assignment/presentation/widgets/app_button.dart';
import 'package:propnex_assignment/presentation/widgets/custom_loading.dart';
import 'package:propnex_assignment/presentation/widgets/custom_snackbar.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class DetailProductScreen extends StatefulWidget {
  final int productId;
  const DetailProductScreen({required this.productId, super.key});

  @override
  State<DetailProductScreen> createState() =>
      _DetailProductScreenState(productId);
}

class _DetailProductScreenState extends State<DetailProductScreen> {
  final int productId;
  int selectedImageIndex = 0;

  _DetailProductScreenState(this.productId);

  final ScreenshotController screenshotController = ScreenshotController();

  Future<void> shareScreenshot() async {
    final image = await screenshotController.capture();

    if (image == null) return;

    final directory = await getTemporaryDirectory();

    final imagePath = File('${directory.path}/product.png');

    await imagePath.writeAsBytes(image);

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(imagePath.path)],
        text: 'Check out this product!',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final state = provider.state;
    final ProductEntity product = provider.products.firstWhere(
      (e) => e.id == productId,
    );
    final reviews = product.reviews;
    final isDiscount = product.discountPercentage > 0;
    double price = 0;
    if (isDiscount) {
      price = product.price * ((100 - product.discountPercentage) / 100);
    }
    return Screenshot(
      controller: screenshotController,
      child: Stack(
        children: [
          Scaffold(
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 150,
                          width: double.maxFinite,
                          child: Image.network(
                            product.images[selectedImageIndex],
                            fit: BoxFit.contain,
                          ),
                        ),
                        GestureDetector(
                              onTap: () => context.goNamed('dashboard'),
                              child: HeroIcon(HeroIcons.chevronLeft, size: 30),
                            )
                            .paddingAll(AppSpacing.xl)
                            .withAlignment(Alignment.topLeft),

                        GestureDetector(
                              onTap: () async {
                                await shareScreenshot();
                              },
                              child: HeroIcon(HeroIcons.share, size: 36),
                            )
                            .paddingAll(AppSpacing.xl)
                            .withAlignment(Alignment.topRight),
                      ],
                    ),
                    SizedBox(height: AppSpacing.l),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          product.title,
                          style: AppTextStyles.h1,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.xs),
                        Text(
                          '\$ ${price.toString().substring(0, price.toString().indexOf('.') + 3)}' +
                              (isDiscount
                                  ? '  (Discount ${product.discountPercentage}% Applied)'
                                  : ''),
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.xs),
                        SizedBox(
                          height: 80,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: product.images.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedImageIndex = index;
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.all(AppSpacing.xs),
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.card,
                                    ),
                                    border: Border.all(),
                                  ),
                                  child: Image.network(
                                    product.images[index],
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                SizedBox(width: AppSpacing.m),
                          ),
                        ),
                        SizedBox(height: AppSpacing.l),
                        Text(
                          'Product Description',
                          style: AppTextStyles.h2,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.m),
                        Text(
                          'Brand: ${product.brand}',
                          style: AppTextStyles.bodyLarge,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.s),
                        Text(
                          'Stock: ${product.stock}',
                          style: AppTextStyles.bodyLarge,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.s),
                        Text(
                          'Status: ${product.availabilityStatus}',
                          style: AppTextStyles.bodyLarge,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.s),
                        Text(
                          'Tags: ${product.tags}',
                          style: AppTextStyles.bodyLarge,
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.s),
                        Text(
                          product.description,
                          style: AppTextStyles.bodyLarge,
                          textAlign: TextAlign.justify,
                        ).withAlignment(Alignment.topLeft),
                        SizedBox(height: AppSpacing.m),
                        Row(
                          children: [
                            HeroIcon(
                              HeroIcons.star,
                              style: HeroIconStyle.solid,
                              color: AppColors.genoaLemon,
                            ),
                            Text(
                              ' (${product.rating}) ',
                              style: AppTextStyles.bodyLarge,
                            ),
                            Text(
                              ' Reviews (${reviews.length})',
                              style: AppTextStyles.h2,
                            ),
                          ],
                        ).withAlignment(Alignment.centerLeft),
                        SizedBox(height: AppSpacing.m),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: reviews.length,
                          itemBuilder: (context, reviewIndex) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 24,
                                      child: HeroIcon(HeroIcons.user),
                                    ),
                                    SizedBox(width: AppSpacing.s),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          reviews[reviewIndex].reviewerName,
                                          style: AppTextStyles.h3,
                                        ),
                                        Text(
                                          reviews[reviewIndex].reviewerEmail,
                                          style: AppTextStyles.bodyLarge,
                                        ),
                                      ],
                                    ),
                                  ],
                                ).paddingTBRL(AppSpacing.m, 0, 0, 0),
                                SizedBox(height: AppSpacing.s),
                                SizedBox(
                                  height: 30,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 5,
                                    itemBuilder: (context, ratingIndex) {
                                      bool isSolid = false;
                                      if (ratingIndex + 1 <=
                                          reviews[reviewIndex].rating) {
                                        isSolid = true;
                                      }
                                      return HeroIcon(
                                        HeroIcons.star,
                                        style: isSolid
                                            ? HeroIconStyle.solid
                                            : null,
                                        color: AppColors.genoaLemon,
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: AppSpacing.s),
                                Text(
                                  '(${reviews[reviewIndex].date.day}/${reviews[reviewIndex].date.month}/${reviews[reviewIndex].date.year})',
                                ).withAlignment(Alignment.centerLeft),
                                Text(
                                  reviews[reviewIndex].comment,
                                  style: AppTextStyles.bodyLarge,
                                ).withAlignment(Alignment.topLeft),
                              ],
                            );
                          },
                          separatorBuilder: (context, reviewIndex) =>
                              SizedBox(width: AppSpacing.l),
                        ),
                        SizedBox(height: AppSpacing.m),
                        Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                isLarge: true,
                                buttonColor: AppColors.tooBlueToBeTrue,
                                contentColor: AppColors.white,
                                content: 'Edit Product',
                                onTap: () {
                                  context.goNamed(
                                    'post_product',
                                    pathParameters: {
                                      'id': productId.toString(),
                                    },
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: AppSpacing.s),
                            Expanded(
                              child: AppButton(
                                isLarge: true,
                                buttonColor: AppColors.glowingBrakeDisc,
                                contentColor: AppColors.white,
                                content: 'Delete Product',
                                onTap: () async {
                                  await provider.deleteProduct(productId);
                                  context.goNamed('dashboard');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    CustomSnackbar.show(
                                      message: provider.stateMessage!,
                                      isError: !provider.stateMessage!.contains(
                                        'Success',
                                      ),
                                      icon:
                                          provider.stateMessage!.contains(
                                            'Success',
                                          )
                                          ? HeroIcons.checkCircle
                                          : HeroIcons.xCircle,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ).paddingAll(AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ),
          CustomLoading(isLoading: state == ProductState.loading),
        ],
      ),
    );
  }
}
