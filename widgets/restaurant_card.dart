import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class RestaurantCard extends StatelessWidget {
  final String name;
  final String tags;
  final double rating;
  final String deliveryInfo;
  final bool isFreeDelivery;

  const RestaurantCard({
    super.key,
    required this.name,
    required this.tags,
    required this.rating,
    required this.deliveryInfo,
    this.isFreeDelivery = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            decoration: const BoxDecoration(
              color: Color(0xFF9796A1), // Placeholder image color
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTypography.h2),
                const SizedBox(height: 5),
                Text(tags, style: AppTypography.bodyMedium),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.rating, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      rating.toString(),
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.dark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Icon(Icons.delivery_dining_outlined, 
                        color: AppColors.secondary, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      isFreeDelivery ? 'Free' : 'Paid',
                      style: AppTypography.labelSmall,
                    ),
                    const SizedBox(width: 20),
                    const Icon(Icons.access_time, 
                        color: AppColors.secondary, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      deliveryInfo,
                      style: AppTypography.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
