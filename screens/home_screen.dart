import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/search_field.dart';
import '../widgets/category_item.dart';
import '../widgets/restaurant_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';

  final List<String> categories = ['All', 'Hot Dog', 'Burger', 'Pizza'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopNavBar(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: AppTypography.h1,
                        children: [
                          const TextSpan(text: 'Hey Halal, '),
                          TextSpan(
                            text: 'Good Afternoon!',
                            style: AppTypography.h1.copyWith(
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SearchField(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('All Categories', style: AppTypography.h2),
                    Row(
                      children: [
                        Text('See All', style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.secondary,
                        )),
                        const Icon(Icons.chevron_right, color: AppColors.secondary),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 20),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return CategoryItem(
                      label: category,
                      isActive: selectedCategory == category,
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Open Restaurants', style: AppTypography.h2),
                    Row(
                      children: [
                        Text('See All', style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.secondary,
                        )),
                        const Icon(Icons.chevron_right, color: AppColors.secondary),
                      ],
                    ),
                  ],
                ),
              ),
              const RestaurantCard(
                name: 'Rose Garden Restaurant',
                tags: 'Burger - Chicken - Riche - Wings',
                rating: 4.7,
                deliveryInfo: '20 min',
              ),
              const RestaurantCard(
                name: 'Burger King',
                tags: 'Burger - American - Fast Food',
                rating: 4.5,
                deliveryInfo: '15 min',
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
