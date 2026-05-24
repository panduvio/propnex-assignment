import 'package:json_annotation/json_annotation.dart';
import 'package:propnex_assignment/data/models/review_model.dart';
import 'package:propnex_assignment/domain/entities/product_entity.dart';

part 'product_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductModel {
  final int id;
  final String title;
  final String? brand;
  final String description;
  final String category;
  final String availabilityStatus;
  final List<String> images;
  @JsonKey(defaultValue: 0, fromJson: _toDouble)
  final double price;
  @JsonKey(defaultValue: 0, fromJson: _toDouble)
  final double discountPercentage;
  @JsonKey(defaultValue: 0, fromJson: _toDouble)
  final double rating;
  @JsonKey(defaultValue: 0)
  final int stock;
  final List<String> tags;
  final List<ReviewModel> reviews;

  ProductModel({
    required this.id,
    required this.title,
    required this.brand,
    required this.description,
    required this.category,
    required this.availabilityStatus,
    required this.images,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.reviews,
  });

  static double _toDouble(dynamic value) {
    if (value is int) return value.toDouble();
    return value ?? 0.0;
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  Map<String, dynamic> toCreateJson() {
    final json = toJson();

    json.remove('id');

    return json;
  }

  factory ProductModel.fromEntity(ProductEntity product) {
    return ProductModel(
      id: product.id,
      title: product.title,
      brand: product.brand,
      description: product.description,
      category: product.category,
      availabilityStatus: product.availabilityStatus,
      images: product.images,
      price: product.price,
      discountPercentage: product.discountPercentage,
      rating: product.rating,
      stock: product.stock,
      tags: product.tags,
      reviews: product.reviews.map((e) => ReviewModel.fromEntity(e)).toList(),
    );
  }

  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      title: title,
      brand: brand ?? '',
      description: description,
      category: category,
      availabilityStatus: availabilityStatus,
      images: images,
      price: price,
      discountPercentage: discountPercentage,
      rating: rating,
      stock: stock,
      tags: tags,
      reviews: reviews.map((e) => e.toEntity()).toList(),
    );
  }

  ProductModel copyWith({
    int? id,
    String? title,
    String? brand,
    String? description,
    String? category,
    String? availabilityStatus,
    List<String>? images,
    double? price,
    double? discountPercentage,
    double? rating,
    int? stock,
    List<String>? tags,
    List<ReviewModel>? reviews,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      brand: brand ?? this.brand,
      description: description ?? this.description,
      category: category ?? this.category,
      availabilityStatus: availabilityStatus ?? this.availabilityStatus,
      images: images ?? this.images,
      price: price ?? this.price,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      tags: tags ?? this.tags,
      reviews: reviews ?? this.reviews,
    );
  }
}
