class Product {
  final String id;
  final String name;
  final String shortDescription;
  final String description;

  final double price;
  final String currency;

  final String thumbnail;
  final List<String> galleryImages;

  final String category;
  final String? subCategory;

  final List<String> tags;

  final double rating;
  final int reviewCount;
  final int totalSold;

  final bool isBestSeller;
  final bool isNewArrival;

  final List<ProductVariant> variants;

  Product({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.description,
    required this.price,
    this.currency = 'ZAR',
    required this.thumbnail,
    this.galleryImages = const [],
    required this.category,
    this.subCategory,
    this.tags = const [],
    this.rating = 0.0,
    this.reviewCount = 0,
    this.totalSold = 0,
    this.isBestSeller = false,
    this.isNewArrival = false,
    this.variants = const [],
  });

  // -------------------------
  // STOCK / AVAILABILITY
  // -------------------------

  bool get isAvailable =>
      variants.isEmpty
          ? true
          : variants.any((v) => v.isAvailable);

  int get totalStock =>
      variants.isEmpty
          ? 0
          : variants.fold(0, (sum, v) => sum + v.stock);

  // -------------------------
  // PRICE LOGIC
  // -------------------------

  double get lowestPrice =>
      variants.isEmpty
          ? price
          : variants.map((v) => v.effectivePrice).reduce(
                (a, b) => a < b ? a : b,
              );

  double get highestPrice =>
      variants.isEmpty
          ? price
          : variants.map((v) => v.effectivePrice).reduce(
                (a, b) => a > b ? a : b,
              );

  String get priceRange {
    if (variants.isEmpty) {
      return '$currency ${price.toStringAsFixed(2)}';
    }

    final min = lowestPrice;
    final max = highestPrice;

    return min == max
        ? '$currency ${min.toStringAsFixed(2)}'
        : '$currency ${min.toStringAsFixed(2)} - $currency ${max.toStringAsFixed(2)}';
  }
}

class ProductVariant {
  final String id;
  final String name;

  final String size;
  final String color;

  final double? price; // optional override
  final int stock;

  final String? sku;
  final String? imageUrl;

  ProductVariant({
    required this.id,
    required this.name,
    required this.size,
    required this.color,
    this.price,
    required this.stock,
    this.sku,
    this.imageUrl,
  });

  bool get isAvailable => stock > 0;

  double get effectivePrice => price ?? 0; 
}