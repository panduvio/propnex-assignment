import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:propnex_assignment/core/constants/app_spacing.dart';
import 'package:propnex_assignment/core/extensions/alignment_extension.dart';
import 'package:propnex_assignment/core/extensions/padding_extension.dart';
import 'package:propnex_assignment/core/helpers/validator_helper.dart';
import 'package:propnex_assignment/core/themes/app_colors.dart';
import 'package:propnex_assignment/core/themes/app_text_styles.dart';
import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/presentation/provider/product_provider.dart';
import 'package:propnex_assignment/presentation/widgets/app_button.dart';
import 'package:propnex_assignment/presentation/widgets/custom_loading.dart';
import 'package:propnex_assignment/presentation/widgets/custom_snackbar.dart';
import 'package:propnex_assignment/presentation/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class PostProductScreen extends StatefulWidget {
  final int productId;
  const PostProductScreen({required this.productId, super.key});

  @override
  State<PostProductScreen> createState() => _PostProductScreenState(productId);
}

class _PostProductScreenState extends State<PostProductScreen> {
  final int productId;

  _PostProductScreenState(this.productId);
  late List<String> tags = [];
  late List<String> stockStatus = ['In Stock', 'Low Stock', 'Out of Stock'];
  late ProductEntity product;
  String? selectedStockStatus;

  final _formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController stockController = TextEditingController();
  TextEditingController stockStatusController = TextEditingController();
  TextEditingController tagsController = TextEditingController();
  TextEditingController categoryController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedStockStatus = stockStatus.first;
    if (productId != -1) {
      setState(() {
        product = context.read<ProductProvider>().products.firstWhere(
          (e) => e.id == productId,
        );
        tags = product.tags;
        titleController.text = product.title;
        brandController.text = product.brand!;
        descriptionController.text = product.description;
        priceController.text = product.price.toString();
        discountController.text = product.discountPercentage.toString();
        stockController.text = product.stock.toString();
        stockStatusController.text = product.availabilityStatus;
        selectedStockStatus = product.availabilityStatus;
        categoryController.text = product.category;
      });
    }
  }

  void addTag() {
    final tag = tagsController.text.trim();

    if (tag.isEmpty) return;

    if (!tags.contains(tag)) {
      setState(() {
        tags.add(tag);
      });
    }

    tagsController.clear();
  }

  void removeTag(String tag) {
    setState(() {
      tags.remove(tag);
    });
  }

  void clearController() {
    setState(() {
      titleController.clear();
      brandController.clear();
      descriptionController.clear();
      priceController.clear();
      discountController.clear();
      stockController.clear();
      stockStatusController.clear();
      categoryController.clear();
      tagsController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final state = provider.state;
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.goNamed('dashboard');
                            clearController();
                          },
                          child: HeroIcon(
                            HeroIcons.chevronLeft,
                          ).withAlignment(Alignment.centerLeft),
                        ),
                        SizedBox(width: AppSpacing.l),
                        Text(
                          productId != -1 ? 'Update Product' : 'Add Product',
                          style: AppTextStyles.h1,
                        ),
                      ],
                    ),
                    CustomTextField(
                      controller: titleController,
                      validator: ValidatorHelper.title,
                      prefixIcon: HeroIcons.inboxStack,
                      label: 'Title',
                      hint: 'Input the product title',
                    ),

                    CustomTextField(
                      controller: brandController,
                      prefixIcon: HeroIcons.sparkles,
                      label: 'Brand',
                      hint: 'Input the product brand',
                    ),

                    CustomTextField(
                      controller: descriptionController,
                      validator: ValidatorHelper.description,
                      prefixIcon: HeroIcons.clipboardDocument,
                      label: 'Description',
                      hint: 'Input the product description',
                    ),

                    CustomTextField(
                      keyboardType: TextInputType.numberWithOptions(),
                      controller: priceController,
                      validator: ValidatorHelper.price,
                      prefixIcon: HeroIcons.currencyDollar,
                      label: 'Price',
                      hint: 'Input the product price',
                    ),

                    CustomTextField(
                      keyboardType: TextInputType.numberWithOptions(),
                      controller: discountController,
                      validator: ValidatorHelper.discount,
                      prefixIcon: HeroIcons.percentBadge,
                      label: 'Discount Percentage',
                      hint: 'Input the discount percentage',
                    ),

                    CustomTextField(
                      keyboardType: TextInputType.numberWithOptions(),
                      controller: stockController,
                      validator: ValidatorHelper.stock,
                      prefixIcon: HeroIcons.rectangleStack,
                      label: 'Stock',
                      hint: 'Input the product stock',
                    ),

                    DropdownButtonFormField<String>(
                      value: selectedStockStatus,
                      decoration: InputDecoration(
                        labelText: 'Stock Status',
                        prefixIcon: Icon(Icons.inventory_2_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: stockStatus.map((status) {
                        return DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedStockStatus = value!;
                        });
                      },
                    ),
                    CustomTextField(
                      controller: tagsController,
                      onSubmitted: (_) => addTag(),
                      prefixIcon: HeroIcons.tag,
                      label: 'Tag',
                      hint: 'Input the product title',
                    ),
                    SizedBox(height: AppSpacing.s),
                    if (tags.isNotEmpty) ...[
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: tags.map((tag) {
                          return Chip(
                            label: Text(tag),
                            deleteIcon: Icon(Icons.close),
                            onDeleted: () => removeTag(tag),
                          );
                        }).toList(),
                      ).withAlignment(Alignment.topLeft),
                    ],
                    SizedBox(height: AppSpacing.m),
                    AppButton(
                      content: 'Post Product',
                      contentColor: AppColors.white,
                      onTap: () async {
                        final isValid = _formKey.currentState!.validate();

                        if (tags.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            CustomSnackbar.show(
                              message: 'Tag is required',
                              icon: HeroIcons.xCircle,
                              isError: true,
                            ),
                          );

                          return;
                        }
                        if (!isValid) return;

                        final newProduct = ProductEntity(
                          id: productId,
                          title: titleController.text,
                          brand: brandController.text,
                          description: descriptionController.text,
                          category: categoryController.text,
                          availabilityStatus: selectedStockStatus!,
                          images: productId == -1 ? [] : product.images,
                          price: double.parse(priceController.text),
                          discountPercentage: double.parse(
                            discountController.text,
                          ),
                          rating: productId == -1 ? 0 : product.rating,
                          stock: int.parse(stockController.text),
                          tags: tags,
                          reviews: productId == -1 ? [] : product.reviews,
                        );
                        productId == -1
                            ? await provider.addProduct(newProduct)
                            : await provider.updateProduct(product);

                        context.goNamed('dashboard');
                        clearController();

                        ScaffoldMessenger.of(context).showSnackBar(
                          CustomSnackbar.show(
                            message: provider.stateMessage!,
                            isError: !provider.stateMessage!.contains(
                              'Success',
                            ),
                            icon: provider.stateMessage!.contains('Success')
                                ? HeroIcons.checkCircle
                                : HeroIcons.xCircle,
                          ),
                        );
                      },
                    ),
                  ],
                ).paddingAll(AppSpacing.xl),
              ),
            ),
          ),
        ),
        CustomLoading(isLoading: state == ProductState.loading),
      ],
    );
  }
}
