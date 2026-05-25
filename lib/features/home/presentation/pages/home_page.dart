import 'package:ecommerce_app/features/home/presentation/widgets/home_search_widget.dart';
import 'package:ecommerce_app/generated/assets.dart';
import 'package:flutter/material.dart';
import '../widgets/brands_list_widget.dart';
import '../widgets/choose_brand_top_bar_row_widget.dart';
import '../widgets/home_bottom_navigation_bar.dart';
import '../widgets/new_arrival_products_grid_view_widget.dart';
import '../widgets/new_arrival_top_barr_row_widget.dart';
import '../widgets/top_bar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> products = [
    {"name": "Shirt", "image": Assets.assetsShirt},
    {"name": "T-Shirt", "image": Assets.assetsTshirt},
    {"name": "Jacket", "image": Assets.assetsJacket},
    {"name": "Blue", "image": Assets.assetsBlue},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TobBarWidget(),
                const SizedBox(height: 20),
                const Text(
                  "Hello",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text("Welcome to Laza", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 20),
                HomeSearchWidget(),
                const SizedBox(height: 30),
                ChooseBrandTopBarRowWidget(),
                const SizedBox(height: 10),
                BrandsListWidget(),
                const SizedBox(height: 30),
                NewArrivalTopBarRowWidget(),
                const SizedBox(height: 15),
                NewArrivalProductsGridViewWidget(products: products),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(),
    );
  }
}
