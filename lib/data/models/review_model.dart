import 'package:json_annotation/json_annotation.dart';
import 'package:propnex_assignment/domain/entities/review_entity.dart';

part 'review_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ReviewModel {
  final int rating;
  final String comment;
  final String reviewerName;
  final String reviewerEmail;
  final DateTime date;

  ReviewModel({
    required this.rating,
    required this.comment,
    required this.reviewerName,
    required this.reviewerEmail,
    required this.date,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);

  factory ReviewModel.fromEntity(ReviewEntity review) {
    return ReviewModel(
      rating: review.rating,
      comment: review.comment,
      reviewerName: review.reviewerName,
      reviewerEmail: review.reviewerEmail,
      date: review.date,
    );
  }

  ReviewEntity toEntity() {
    return ReviewEntity(
      rating: rating,
      comment: comment,
      reviewerName: reviewerName,
      reviewerEmail: reviewerEmail,
      date: date,
    );
  }
}
