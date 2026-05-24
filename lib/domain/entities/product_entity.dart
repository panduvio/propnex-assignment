import 'package:propnex_assignment/domain/entities/review_entity.dart';

class ProductEntity {
  final int id;
  final String title;
  final String? brand;
  final String description;
  final String category;
  final String availabilityStatus;
  final List<String> images;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final List<ReviewEntity> reviews;

  ProductEntity({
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
}
