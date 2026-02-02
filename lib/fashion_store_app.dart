import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shopping_cart_provider.dart';
import 'screens/home_screen.dart';
import 'resources/app_colors.dart';

class FashionStoreApp extends StatelessWidget {
  const FashionStoreApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ShoppingCartProvider(),
      child: MaterialApp(
        title: 'Fashion Store App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.backgroundColor,
          colorScheme: ColorScheme.light(
            primary: AppColors.primaryColor,
            secondary: AppColors.secondaryColor,
          ),
        ),
        home: HomeScreen(),
      ),
    );
  }
}