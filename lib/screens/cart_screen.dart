import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../shopping_cart_provider.dart';
import '../models/product_model.dart';
import '../resources/app_colors.dart';
import '../resources/app_styles.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<ShoppingCartProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.cardBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primaryTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Cart',
          style: AppTextStyles.appBarTitleStyle.copyWith(
            color: AppColors.primaryTextColor,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.primaryTextColor,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: cartProvider.cartProducts.isEmpty
          ? _buildEmptyCart()
          : _buildCartContent(context, cartProvider),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: AppColors.normalIconColor,
          ),
          SizedBox(height: AppSpacing.mediumSpacing),
          Text(
            'Your cart is empty',
            style: AppTextStyles.emptyCartStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent(BuildContext context, ShoppingCartProvider cartProvider) {
    return Column(
      children: [
        _buildCartHeader(cartProvider),
        _buildCartItemsList(cartProvider),
        _buildCartSummary(context, cartProvider),
      ],
    );
  }

  Widget _buildCartHeader(ShoppingCartProvider cartProvider) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.mediumSpacing,
        vertical: AppSpacing.smallSpacing,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          '${cartProvider.totalProductQuantity} Items',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.secondaryTextColor,
          ),
        ),
      ),
    );
  }

  Widget _buildCartItemsList(ShoppingCartProvider cartProvider) {
    return Expanded(
      child: ListView.builder(
        padding: AppSpacing.defaultPadding,
        itemCount: cartProvider.cartProducts.length,
        itemBuilder: (context, index) {
          final cartProduct = cartProvider.cartProducts[index];
          return _buildCartItem(cartProvider, cartProduct);
        },
      ),
    );
  }

  Widget _buildCartItem(ShoppingCartProvider cartProvider, ProductModel cartProduct) {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.mediumSpacing),
      padding: AppSpacing.cardPadding,
      decoration: AppDecorations.cartItemCardDecoration,
      child: Row(
        children: [
          _buildProductImage(cartProduct),
          SizedBox(width: 12),
          _buildProductDetails(cartProduct),
          _buildProductSize(cartProduct),
          SizedBox(width: AppSpacing.mediumSpacing),
          _buildQuantityControls(cartProvider, cartProduct),
          SizedBox(width: 12),
          _buildDeleteButton(cartProvider, cartProduct),
        ],
      ),
    );
  }

  Widget _buildProductImage(ProductModel cartProduct) {
    return Container(
      width: AppSizes.cartImageSize,
      height: AppSizes.cartImageSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.backgroundColor,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          cartProduct.productImagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.image);
          },
        ),
      ),
    );
  }

  Widget _buildProductDetails(ProductModel cartProduct) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cartProduct.productName,
            style: AppTextStyles.cartItemNameStyle,
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Text(
                '£${cartProduct.productPrice.toStringAsFixed(2)}',
                style: AppTextStyles.productPriceStyle,
              ),
              SizedBox(width: 8),
              Text(
                '£100',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryTextColor,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductSize(ProductModel cartProduct) {
    return Text(
      cartProduct.productSize,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildQuantityControls(ShoppingCartProvider cartProvider, ProductModel cartProduct) {
    return Column(
      children: [
        _buildQuantityButton(
          icon: Icons.add,
          onTap: () => cartProvider.increaseProductQuantity(cartProduct.productId),
        ),
        SizedBox(height: AppSpacing.smallSpacing),
        Text(
          '${cartProduct.productQuantity}',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.smallSpacing),
        _buildQuantityButton(
          icon: Icons.remove,
          onTap: () => cartProvider.decreaseProductQuantity(cartProduct.productId),
        ),
      ],
    );
  }

  Widget _buildQuantityButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderColor),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }

  Widget _buildDeleteButton(ShoppingCartProvider cartProvider, ProductModel cartProduct) {
    return IconButton(
      icon: Icon(
        Icons.delete_outline,
        color: AppColors.deleteButtonColor,
      ),
      onPressed: () => cartProvider.removeProductFromCart(cartProduct),
    );
  }

  Widget _buildCartSummary(BuildContext context, ShoppingCartProvider cartProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: AppDecorations.summaryContainerDecoration,
      child: Column(
        children: [
          _buildSummaryRow(
            label: 'Sub total :',
            value: '£${cartProvider.cartSubtotal.toStringAsFixed(2)}',
          ),
          SizedBox(height: 12),
          _buildSummaryRow(
            label: 'Shipping :',
            value: '£${cartProvider.shippingCost.toStringAsFixed(2)}',
          ),
          Divider(height: 24),
          _buildTotalRow(
            label: 'Bag Total :',
            value: '£${cartProvider.cartTotal.toStringAsFixed(2)}',
          ),
          SizedBox(height: 20),
          _buildCheckoutButton(context),
        ],
      ),
    );
  }

  Widget _buildSummaryRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.secondaryTextColor,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: AppColors.priceTextColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.totalLabelStyle),
        Text(value, style: AppTextStyles.totalPriceStyle),
      ],
    );
  }

  Widget _buildCheckoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () => _showCheckoutDialog(context),
        style: AppButtonStyles.checkoutButtonStyle,
        child: Text(
          'Checkout',
          style: AppTextStyles.buttonTextLargeStyle,
        ),
      ),
    );
  }

  void _showCheckoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Checkout'),
        content: Text('Proceeding to checkout...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}