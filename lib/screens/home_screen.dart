import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../shopping_cart_provider.dart';
import '../models/product_model.dart';
import '../resources/app_colors.dart';
import '../resources/app_styles.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<ShoppingCartProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, cartProvider),
            _buildProductsGrid(context, cartProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ShoppingCartProvider cartProvider) {
    return Padding(
      padding: AppSpacing.defaultPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildGreeting(),
          _buildCartIcon(context, cartProvider),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello,',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.secondaryTextColor,
          ),
        ),
        Text(
          'Brie Larson',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildCartIcon(BuildContext context, ShoppingCartProvider cartProvider) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(Icons.shopping_cart, size: 28),
          onPressed: () => _navigateToCart(context),
        ),
        if (cartProvider.totalProductQuantity > 0)
          _buildCartBadge(cartProvider),
      ],
    );
  }

  Widget _buildCartBadge(ShoppingCartProvider cartProvider) {
    return Positioned(
      right: 8,
      top: 8,
      child: Container(
        padding: EdgeInsets.all(4),
        decoration: AppDecorations.badgeDecoration,
        constraints: BoxConstraints(
          minWidth: AppSizes.badgeSize,
          minHeight: AppSizes.badgeSize,
        ),
        child: Text(
          '${cartProvider.totalProductQuantity}',
          style: AppTextStyles.badgeCountStyle,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  void _navigateToCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartScreen()),
    );
  }

  Widget _buildProductsGrid(BuildContext context, ShoppingCartProvider cartProvider) {
    return Expanded(
      child: Padding(
        padding: AppSpacing.defaultPadding,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: AppSpacing.mediumSpacing,
            mainAxisSpacing: AppSpacing.mediumSpacing,
          ),
          itemCount: cartProvider.availableProducts.length,
          itemBuilder: (context, index) {
            final product = cartProvider.availableProducts[index];
            return _buildProductCard(context, cartProvider, product);
          },
        ),
      ),
    );
  }

  Widget _buildProductCard(
      BuildContext context,
      ShoppingCartProvider cartProvider,
      ProductModel product,
      ) {
    return GestureDetector(
      onTap: () => _addProductToCart(context, cartProvider, product),
      child: Container(
        decoration: AppDecorations.productCardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProductImage(cartProvider, product),
            _buildProductInfo(product),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(ShoppingCartProvider cartProvider, ProductModel product) {
    return Expanded(
      flex: 3,
      child: Stack(
        children: [
          _buildImageContainer(product),
          _buildFavoriteButton(cartProvider, product),
        ],
      ),
    );
  }

  Widget _buildImageContainer(ProductModel product) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
        color: AppColors.backgroundColor,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
        child: Image.asset(
          product.productImagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.image,
              size: AppSizes.largeIconSize,
            );
          },
        ),
      ),
    );
  }

  Widget _buildFavoriteButton(ShoppingCartProvider cartProvider, ProductModel product) {
    return Positioned(
      top: AppSpacing.smallSpacing,
      right: AppSpacing.smallSpacing,
      child: GestureDetector(
        onTap: () => cartProvider.toggleProductFavorite(product.productId),
        child: Container(
          padding: EdgeInsets.all(6),
          decoration: AppDecorations.favoriteButtonDecoration,
          child: Icon(
            product.isFavoriteProduct
                ? Icons.favorite
                : Icons.favorite_border,
            color: product.isFavoriteProduct
                ? AppColors.favoriteIconColor
                : AppColors.normalIconColor,
            size: AppSizes.iconSize,
          ),
        ),
      ),
    );
  }

  Widget _buildProductInfo(ProductModel product) {
    return Expanded(
      flex: 1,
      child: Padding(
        padding: AppSpacing.smallPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              product.productName,
              style: AppTextStyles.productNameStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              '£${product.productPrice.toStringAsFixed(2)}',
              style: AppTextStyles.productPriceStyle,
            ),
          ],
        ),
      ),
    );
  }

  void _addProductToCart(
      BuildContext context,
      ShoppingCartProvider cartProvider,
      ProductModel product,
      ) {
    cartProvider.addProductToCart(product);
    _showAddedToCartSnackBar(context);
  }

  void _showAddedToCartSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to cart'),
        duration: Duration(milliseconds: 800),
        backgroundColor: Colors.green,
      ),
    );
  }
}