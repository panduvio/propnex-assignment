// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  brand: json['brand'] as String?,
  description: json['description'] as String,
  category: json['category'] as String,
  availabilityStatus: json['availabilityStatus'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
  price: json['price'] == null ? 0 : ProductModel._toDouble(json['price']),
  discountPercentage: json['discountPercentage'] == null
      ? 0
      : ProductModel._toDouble(json['discountPercentage']),
  rating: json['rating'] == null ? 0 : ProductModel._toDouble(json['rating']),
  stock: (json['stock'] as num?)?.toInt() ?? 0,
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  reviews: (json['reviews'] as List<dynamic>)
      .map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'brand': instance.brand,
      'description': instance.description,
      'category': instance.category,
      'availabilityStatus': instance.availabilityStatus,
      'images': instance.images,
      'price': instance.price,
      'discountPercentage': instance.discountPercentage,
      'rating': instance.rating,
      'stock': instance.stock,
      'tags': instance.tags,
      'reviews': instance.reviews.map((e) => e.toJson()).toList(),
    };
