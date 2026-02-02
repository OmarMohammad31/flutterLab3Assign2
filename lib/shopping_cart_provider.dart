import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'models/product_model.dart';
import 'resources/app_assets.dart';

class ShoppingCartProvider extends ChangeNotifier {
  List<ProductModel> availableProducts = [
    ProductModel(
      productId: '1',
      productName: 'Jacket Boucle',
      productPrice: 72.59,
      productImagePath: AppAssets.productImage1,
      productSize: 'XL',
    ),
    ProductModel(
      productId: '2',
      productName: 'Jacket Boucle',
      productPrice: 72.59,
      productImagePath: AppAssets.productImage2,
      productSize: 'L',
    ),
    ProductModel(
      productId: '3',
      productName: 'Jacket Boucle',
      productPrice: 72.59,
      productImagePath: AppAssets.productImage3,
      productSize: 'M',
    ),
    ProductModel(
      productId: '4',
      productName: 'Jacket Boucle',
      productPrice: 72.59,
      productImagePath: AppAssets.productImage4,
      productSize: 'XL',
    ),
  ];

  List<ProductModel> cartProducts = [];

  ShoppingCartProvider() {
    loadStoredData();
  }

  void toggleProductFavorite(String productId) {
    ProductModel selectedProduct =
    availableProducts.firstWhere((product) => product.productId == productId);
    selectedProduct.isFavoriteProduct = !selectedProduct.isFavoriteProduct;
    notifyListeners();
    saveFavoriteProducts();
  }

  void addProductToCart(ProductModel product) {
    int existingProductIndex =
    cartProducts.indexWhere((item) => item.productId == product.productId);

    if (existingProductIndex != -1) {
      cartProducts[existingProductIndex].productQuantity++;
    } else {
      ProductModel newCartProduct = ProductModel(
        productId: product.productId,
        productName: product.productName,
        productPrice: product.productPrice,
        productImagePath: product.productImagePath,
        productSize: product.productSize,
        isFavoriteProduct: product.isFavoriteProduct,
        productQuantity: 1,
      );
      cartProducts.add(newCartProduct);
    }
    notifyListeners();
    saveCartProducts();
  }

  void increaseProductQuantity(String productId) {
    ProductModel selectedProduct =
    cartProducts.firstWhere((product) => product.productId == productId);
    selectedProduct.productQuantity++;
    notifyListeners();
    saveCartProducts();
  }

  void decreaseProductQuantity(String productId) {
    ProductModel selectedProduct =
    cartProducts.firstWhere((product) => product.productId == productId);
    if (selectedProduct.productQuantity > 1) {
      selectedProduct.productQuantity--;
      notifyListeners();
      saveCartProducts();
    }
  }

  void removeProductFromCart(ProductModel product) {
    cartProducts.remove(product);
    notifyListeners();
    saveCartProducts();
  }

  int get totalCartItems => cartProducts.length;

  int get totalProductQuantity =>
      cartProducts.fold(0, (sum, item) => sum + item.productQuantity);

  double get cartSubtotal => cartProducts.fold(
      0, (sum, item) => sum + (item.productPrice * item.productQuantity));

  double get shippingCost => 12.50;

  double get cartTotal => cartSubtotal + shippingCost;

  // Storage Methods
  void loadStoredData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Load favorites
    List<String>? storedFavoriteIds = prefs.getStringList('favorite_products');
    if (storedFavoriteIds != null) {
      for (var product in availableProducts) {
        if (storedFavoriteIds.contains(product.productId)) {
          product.isFavoriteProduct = true;
        }
      }
    }

    // Load cart
    String? storedCartJson = prefs.getString('shopping_cart');
    if (storedCartJson != null) {
      List<dynamic> cartData = jsonDecode(storedCartJson);
      cartProducts = cartData.map((item) {
        ProductModel product = availableProducts
            .firstWhere((p) => p.productId == item['product_id']);
        return ProductModel(
          productId: product.productId,
          productName: product.productName,
          productPrice: product.productPrice,
          productImagePath: product.productImagePath,
          productSize: product.productSize,
          productQuantity: item['product_quantity'],
        );
      }).toList();
    }

    notifyListeners();
    print('Finished loading stored data');
  }

  void saveFavoriteProducts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteProductIds = availableProducts
        .where((product) => product.isFavoriteProduct)
        .map((product) => product.productId)
        .toList();
    await prefs.setStringList('favorite_products', favoriteProductIds);
    print('Saved favorite products');
  }

  void saveCartProducts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> cartData = cartProducts
        .map((product) => {
      'product_id': product.productId,
      'product_quantity': product.productQuantity,
    })
        .toList();
    await prefs.setString('shopping_cart', jsonEncode(cartData));
    print('Saved cart products');
  }
}