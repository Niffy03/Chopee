import 'package:eatingg/models/restaurant.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'search_screen.dart';
import 'restaurant_view.dart';

List<String> restaurantImages = [
  'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38',
  'https://images.unsplash.com/photo-1555939594-58d7cb561ad1',
  'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe',
];

class FoodCategory {
  final String name;
  final String image;
  final String? subtitle;

  FoodCategory({required this.name, required this.image, this.subtitle});
}

final List<FoodCategory> categories = [
  FoodCategory(
    name: 'All',
    image: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe',
  ),
  FoodCategory(
    name: 'Pizza',
    image: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38',
    subtitle: '12 places',
  ),
  FoodCategory(
    name: 'Burger',
    image: 'https://images.unsplash.com/photo-1550547660-d9450f859349',
    subtitle: 'Starting \$50',
  ),
  FoodCategory(
    name: 'drinks',
    image: 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=400',
    subtitle: '6 places',
  ),
];

class HomeContent extends StatelessWidget {
  final Position position;

  const HomeContent({super.key, required this.position});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'DELIVER TO',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Halal Lab office',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              CircleAvatar(
                backgroundColor: Colors.orange,
                child: Icon(Icons.shopping_bag, color: Colors.white),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Hey Halal, Good Afternoon!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 16),

          /// Search Bar
          TextField(
            readOnly: true, // 👈 Important
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },

            decoration: InputDecoration(
              hintText: 'Search dishes, restaurants',
              prefixIcon: const Icon(Icons.search),

              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// Categories Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'All Categories',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text('See All', style: TextStyle(color: Colors.orange)),
            ],
          ),

          const SizedBox(height: 14),
          CategorySection(),

          /// Categories Row
          const SizedBox(height: 28),

          /// Restaurants Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Open Restaurants',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text('See All', style: TextStyle(color: Colors.orange)),
            ],
          ),

          /// Restaurants List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: restaurantImages.length,
            itemBuilder: (context, index) {
              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RestaurantViewScreen(
                        restaurant: Restaurant(
                          name: 'Rose Garden Restaurant',
                          image: restaurantImages[index],
                          categories: 'Burger · Chicken · Rice · Wings',
                          rating: 4.7,
                          deliveryFee: 'Free',
                          deliveryTime: '20 min',
                          description: 'Fresh meals, fast delivery, great taste'
                        ),
                      ),
                    ),
                  );
                },
                child: RestaurantCard(
                  imageUrl: restaurantImages[index],
                  name: 'Rose Garden Restaurant',
                  categories: 'Burger · Chicken · Rice · Wings',
                  rating: 4.7,
                  deliveryFee: 'Free',
                  deliveryTime: '20 min',
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// CATEGORY CHIP WIDGET
///////////////////////////////////////////////////////////

class CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const CategoryChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.white),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class CategorySection extends StatefulWidget {
  const CategorySection({super.key});

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170, // fixed height prevents jump
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: SizedBox(
              width: 120, // fixed width for all items
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  /// Image wrapper (keeps alignment)
                  SizedBox(
                    height: 100,
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: isSelected ? 90 : 60,
                        width: isSelected ? 90 : 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(category.image),
                            fit: BoxFit.cover,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 8,
                                  ),
                                ]
                              : [],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// Name
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 4),

                  /// Subtitle placeholder (prevents jump)
                  SizedBox(
                    height: 16,
                    child: isSelected && category.subtitle != null
                        ? Text(
                            category.subtitle!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          )
                        : null,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

///////////////////////////////////////////////////////////
/// RESTAURANT CARD WIDGET
///////////////////////////////////////////////////////////

class RestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double rating;
  final String categories;
  final String deliveryFee;
  final String deliveryTime;

  const RestaurantCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.categories,
    required this.deliveryFee,
    required this.deliveryTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// Details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Restaurant Name
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                /// Categories
                Text(
                  categories,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),

                const SizedBox(height: 10),

                /// Rating | Delivery | Time
                Row(
                  children: [
                    /// ⭐ Rating
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),

                    const SizedBox(width: 16),

                    /// 🚚 Delivery
                    Row(
                      children: [
                        const Icon(
                          Icons.local_shipping,
                          color: Colors.orange,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          deliveryFee,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),

                    const SizedBox(width: 16),

                    /// ⏱ Time
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: Colors.orange,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          deliveryTime,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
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
