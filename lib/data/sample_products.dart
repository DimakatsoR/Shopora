import 'package:shopora/model/product.dart';

final List<Product> sampleProducts = [
 Product(
  id: 'tshirt-premium-001',
  name: 'Premium Cotton T-Shirt',
  shortDescription: 'Ultra-soft 100% organic cotton t-shirt',
  description:
      'Made from premium organic cotton. Soft, durable and perfect for everyday wear.',

  price: 29.99,
  currency: 'ZAR',

  thumbnail: 'assets/images/image1.png',

  galleryImages: [
    'assets/images/tshirt-front.png',
    'assets/images/tshirt-back.png',
  ],

  category: 'Apparel',
  subCategory: 'T-Shirts',

  tags: ['tshirt', 'cotton', 'casual'],

  rating: 4.8,
  reviewCount: 234,
  totalSold: 1250,

  isBestSeller: true,
  isNewArrival: false,

  variants: [
    ProductVariant(
      id: 'v1',
      name: 'Small - Black',
      size: 'S',
      color: 'Black',
      price: 29.99,
      stock: 10,
      sku: 'TS-S-BLK',
      imageUrl: 'assets/images/tshirt-black.png',
    ),

    ProductVariant(
      id: 'v2',
      name: 'Medium - Black',
      size: 'M',
      color: 'Black',
      price: 29.99,
      stock: 15,
      sku: 'TS-M-BLK',
      imageUrl: 'assets/images/tshirt-black.png',
    ),

    ProductVariant(
      id: 'v3',
      name: 'Large - White',
      size: 'L',
      color: 'White',
      price: 29.99,
      stock: 8,
      sku: 'TS-L-WHT',
      imageUrl: 'assets/images/tshirt-white.png',
    ),
  ],
),

Product(
  id: 'hoodie-winter-002',
  name: 'Essential Winter Hoodie',
  shortDescription: 'Warm fleece hoodie for cold weather comfort',
  description:
      'A premium fleece-lined hoodie designed for warmth and everyday comfort. Perfect for winter wear with a relaxed fit and soft interior lining.',

  price: 49.99,
  currency: 'ZAR',

  thumbnail: 'assets/images/image1.png',

  galleryImages: [
    'assets/images/hoodie-front.png',
    'assets/images/hoodie-back.png',
    'assets/images/hoodie-detail.png',
  ],

  category: 'Apparel',
  subCategory: 'Hoodies',

  tags: ['hoodie', 'winter', 'fleece', 'warm', 'casual'],

  rating: 4.6,
  reviewCount: 180,
  totalSold: 890,

  isBestSeller: true,
  isNewArrival: true,

  variants: [
    ProductVariant(
      id: 'hd1',
      name: 'Small - Grey',
      size: 'S',
      color: 'Grey',
      price: 49.99,
      stock: 12,
      sku: 'HD-S-GRY',
      imageUrl: 'assets/images/hoodie-grey.png',
    ),

    ProductVariant(
      id: 'hd2',
      name: 'Medium - Grey',
      size: 'M',
      color: 'Grey',
      price: 49.99,
      stock: 20,
      sku: 'HD-M-GRY',
      imageUrl: 'assets/images/hoodie-grey.png',
    ),

    ProductVariant(
      id: 'hd3',
      name: 'Large - Black',
      size: 'L',
      color: 'Black',
      price: 52.99, // slightly more expensive size
      stock: 8,
      sku: 'HD-L-BLK',
      imageUrl: 'assets/images/hoodie-black.png',
    ),

    ProductVariant(
      id: 'hd4',
      name: 'XL - Black',
      size: 'XL',
      color: 'Black',
      price: 52.99,
      stock: 5,
      sku: 'HD-XL-BLK',
      imageUrl: 'assets/images/hoodie-black.png',
    ),
  ],
),
];