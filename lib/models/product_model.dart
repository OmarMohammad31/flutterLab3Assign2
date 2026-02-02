class ProductModel {
  final String productId;
  final String productName;
  final double productPrice;
  final String productImagePath;
  final String productSize;
  bool isFavoriteProduct;
  int productQuantity;

  ProductModel({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImagePath,
    this.productSize = 'XL',
    this.isFavoriteProduct = false,
    this.productQuantity = 1,
  });

  ProductModel copyWith({
    String? productId,
    String? productName,
    double? productPrice,
    String? productImagePath,
    String? productSize,
    bool? isFavoriteProduct,
    int? productQuantity,
  }) {
    return ProductModel(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productPrice: productPrice ?? this.productPrice,
      productImagePath: productImagePath ?? this.productImagePath,
      productSize: productSize ?? this.productSize,
      isFavoriteProduct: isFavoriteProduct ?? this.isFavoriteProduct,
      productQuantity: productQuantity ?? this.productQuantity,
    );
  }
}