import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for Products, Brands and More',
          hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.mic, color: AppColors.textGrey)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt, color: AppColors.textGrey)),
            ],
          ),
        ),
      ),
    );
  }
}
