class ReviewEntity {
  final int rating;
  final String comment;
  final String reviewerName;
  final String reviewerEmail;
  final DateTime date;

  ReviewEntity({
    required this.rating,
    required this.comment,
    required this.reviewerName,
    required this.reviewerEmail,
    required this.date,
  });
}
