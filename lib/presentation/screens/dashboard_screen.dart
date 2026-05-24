import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:propnex_assignment/core/constants/app_radius.dart';
import 'package:propnex_assignment/core/constants/app_spacing.dart';
import 'package:propnex_assignment/core/extensions/padding_extension.dart';
import 'package:propnex_assignment/core/extensions/theme_extension.dart';
import 'package:propnex_assignment/presentation/provider/product_provider.dart';
import 'package:propnex_assignment/presentation/screens/dashboard_skeleton.dart';
import 'package:propnex_assignment/presentation/widgets/app_button.dart';
import 'package:propnex_assignment/presentation/widgets/custom_search_bar.dart';
import 'package:propnex_assignment/presentation/widgets/product_card.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  TextEditingController searchController = TextEditingController();
  int selectedCategoryIndex = -1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      context.read<ProductProvider>().getAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = context.watch<ProductProvider>().filteredProducts;
    final categories = context.watch<ProductProvider>().categories;
    final shownProducts = context.watch<ProductProvider>().shownProducts;
    final isShownAll = context.watch<ProductProvider>().isShownAll;
    final state = context.watch<ProductProvider>().state;
    if (state == ProductState.loading) {
      return DashboardSkeleton();
    }
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: HeroIcon(HeroIcons.plus),
        onPressed: () {
          context.goNamed(
            'post_product',
            pathParameters: {'id': (-1).toString()},
          );
        },
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<ProductProvider>().getAllProducts();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomSearchBar(
                controller: searchController,
                onChanged: (value) {
                  context.read<ProductProvider>().filterProducts(value);
                },
                onLeadingPressed: () {},
              ).paddingTBRL(AppSpacing.xl, 0, 0, 0),
              SizedBox(height: AppSpacing.m),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (selectedCategoryIndex == index) {
                            selectedCategoryIndex = -1;
                            context.read<ProductProvider>().getAllProducts();
                            return;
                          }
                          selectedCategoryIndex = index;
                        });
                        context.read<ProductProvider>().showProductsByCategory(
                          categories[index],
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(AppSpacing.m),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.card),
                          color: selectedCategoryIndex == index
                              ? context.colors.secondary
                              : context.colors.primary,
                        ),
                        child: Text(categories[index]),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      SizedBox(width: AppSpacing.s),
                ),
              ),
              filteredProducts.isEmpty
                  ? Center(child: Text('No Product Available!!'))
                  : ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: shownProducts,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => context.goNamed(
                            'detail_product',
                            pathParameters: {
                              'id': filteredProducts[index].id.toString(),
                            },
                          ),
                          child: ProductCard(
                            title: filteredProducts[index].title,
                            image: filteredProducts[index].images[0],
                            price: filteredProducts[index].price.toString(),
                            brand: '${filteredProducts[index].brand}',
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: AppSpacing.m),
                    ),
              filteredProducts.length > 10
                  ? AppButton(
                      isLarge: false,
                      isOutline: true,
                      content: isShownAll ? 'Show Less' : 'Show All',
                      onTap: () {
                        isShownAll
                            ? context.read<ProductProvider>().showLessProducts()
                            : context.read<ProductProvider>().showAllProducts();
                      },
                    ).paddingSymmetrical(AppSpacing.xxl, AppSpacing.m)
                  : SizedBox(),
            ],
          ).paddingAll(AppSpacing.xl),
        ),
      ),
    );
  }
}
