import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  Widget shimmerBox({
    double height = 16,
    double width = double.infinity,
    BorderRadius? radius,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: radius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(height: 18, width: 140),
              shimmerBox(height: 40, width: 40, radius: BorderRadius.circular(20)),
            ],
          ),

          const SizedBox(height: 16),

          shimmerBox(height: 20, width: 220),

          const SizedBox(height: 20),

          /// Search bar
          shimmerBox(height: 50, radius: BorderRadius.circular(14)),

          const SizedBox(height: 24),

          /// Categories
          shimmerBox(height: 18, width: 140),
          const SizedBox(height: 12),

          Row(
            children: List.generate(
              4,
              (index) => Padding(
                padding: const EdgeInsets.only(right: 12),
                child: shimmerBox(
                  height: 40,
                  width: 90,
                  radius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          /// Restaurants
          shimmerBox(height: 18, width: 160),
          const SizedBox(height: 12),

          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (_, __) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: shimmerBox(
                  height: 180,
                  radius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
