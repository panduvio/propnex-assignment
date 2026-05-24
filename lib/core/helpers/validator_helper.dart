class ValidatorHelper {
  ValidatorHelper._();

  static String? title(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Title is required';
    }

    return null;
  }

  static String? description(String? value) {
    if (value == null || value.isEmpty) {
      return 'Description is required';
    }

    if (value.length < 8) {
      return 'Description must be at least 20 characters';
    }

    return null;
  }

  static String? price(String? value) {
    if (value == null || value.trim().isEmpty || double.parse(value) <= 0) {
      return 'Price is required';
    }

    return null;
  }

  static String? discount(String? value) {
    if (value == '') return null;
    if (double.parse(value!) < 0) {
      return 'Discount can\'t be negative';
    }

    return null;
  }

  static String? stock(String? value) {
    if (value == '') return null;
    if (int.parse(value!) < 0) {
      return 'Stock can\'t be negative';
    }

    return null;
  }

  static String? tag(List<String>? value) {
    if (value == null || value.isEmpty) {
      return 'Tag is required';
    }

    return null;
  }
}
