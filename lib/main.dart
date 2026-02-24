import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rathtech_flipcart/core/app_theme.dart';
import 'package:rathtech_flipcart/repositories/category_repository.dart' show CategoryRepository;
import 'package:rathtech_flipcart/repositories/product_repository.dart' show ProductRepository;
import 'package:rathtech_flipcart/routes/app_router.dart' show AppRouter;
import 'package:rathtech_flipcart/services/mock_api_service.dart' show MockApiService;
import 'package:rathtech_flipcart/viewmodels/home_viewmodel.dart';

import 'viewmodels/product_viewmodel.dart';
import 'viewmodels/cart_viewmodel.dart';

void main() {
  final apiService = MockApiService();
  
  runApp(
    MultiProvider(
      providers: [
        Provider<ProductRepository>(create: (_) => ProductRepository(apiService)),
        Provider<CategoryRepository>(create: (_) => CategoryRepository(apiService)),
        ChangeNotifierProxyProvider2<ProductRepository, CategoryRepository, HomeViewModel>(
          create: (context) => HomeViewModel(
            context.read<ProductRepository>(),
            context.read<CategoryRepository>(),
          )..initHome(),
          update: (context, productRepo, categoryRepo, previous) => 
            previous ?? HomeViewModel(productRepo, categoryRepo),
        ),
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) => ProductViewModel(context.read<ProductRepository>()),
        ),
        ChangeNotifierProvider<CartViewModel>(
          create: (context) => CartViewModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flipkart Clone',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}
