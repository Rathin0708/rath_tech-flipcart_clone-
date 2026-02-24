import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/app_colors.dart';
import '../../../viewmodels/home_viewmodel.dart';
import '../../../widgets/custom_search_bar.dart';
import '../../../widgets/product_card.dart';
import '../../../widgets/category_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: AppColors.primaryBlue,
        title: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: CachedNetworkImage(
            imageUrl: 'https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/flipkart-plus_8d85f4.png',
            height: 20,
            placeholder: (context, url) => const SizedBox(width: 80, height: 20),
            errorWidget: (context, url, error) => const Text('Flipkart', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.white)),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add_box_outlined, color: AppColors.white)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: AppColors.white)),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: CustomSearchBar(),
        ),
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return _buildShimmerLoading();
          }
          return RefreshIndicator(
            onRefresh: () => viewModel.initHome(),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildCategorySection(viewModel),
                  _buildBannerCarousel(),
                  _buildFeaturedProductsGrid(viewModel),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => Container(
          margin: const EdgeInsets.all(12),
          height: 100,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildCategorySection(HomeViewModel viewModel) {
    return Container(
      height: 110,
      color: AppColors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: viewModel.categories.length,
        itemBuilder: (context, index) {
          final category = viewModel.categories[index];
          return CategoryItem(
            title: category.title,
            imageUrl: category.imageUrl,
          );
        },
      ),
    );
  }

  Widget _buildBannerCarousel() {
    final List<String> banners = [
      'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?auto=format&fit=crop&q=80&w=800&h=400',
      'https://images.unsplash.com/photo-1607083206968-13611e3d76db?auto=format&fit=crop&q=80&w=800&h=400',
      'https://images.unsplash.com/photo-1544441893-675973e31985?auto=format&fit=crop&q=80&w=800&h=400',
    ];
    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(vertical: 8),
      color: AppColors.white,
      child: PageView.builder(
        itemCount: banners.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: banners[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: Colors.grey[300]),
                errorWidget: (context, url, error) => Container(color: AppColors.primaryBlue.withOpacity(0.1)),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedProductsGrid(HomeViewModel viewModel) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      color: AppColors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recently Viewed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textGrey),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: viewModel.featuredProducts.length,
            itemBuilder: (context, index) {
              final product = viewModel.featuredProducts[index];
              return ProductCard(
                imageUrl: product.imageUrl,
                title: product.title,
                price: product.price,
                oldPrice: product.oldPrice,
                discount: product.discount,
              );
            },
          ),
        ],
      ),
    );
  }
}
