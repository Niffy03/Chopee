
import 'package:eatingg/screens/home_screen.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.red),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          },
        ),
        title: const Text("Search", style: TextStyle(color: Colors.black)),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.black,
                ),
                onPressed: () {},
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    "2",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _searchField(),
            const SizedBox(height: 20),

            const Text("Recent Keywords", style: _sectionTitle),
            const SizedBox(height: 10),
            _recentKeywords(),

            const SizedBox(height: 20),
            const Text("Suggested Restaurants", style: _sectionTitle),
            const SizedBox(height: 10),
            _restaurantTile(
              "America Spicy Shop",
              "https://images.unsplash.com/photo-1555992336-03a23c7b20b1",
              4.7,
            ),
            _restaurantTile(
              "Pansi Restaurant",
              "https://images.unsplash.com/photo-1550547660-d9450f859349",
              4.3,
            ),
            _restaurantTile(
              "Cafeno Coffee Club",
              "https://images.unsplash.com/photo-1509042239860-f550ce710b93",
              4.0,
            ),

            const SizedBox(height: 20),
            const Text("Popular Fast Food", style: _sectionTitle),
            const SizedBox(height: 10),
            _popularFood(),
          ],
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------

  Widget _searchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Pizza",
        prefixIcon: const Icon(Icons.search),
        suffixIcon: const Icon(Icons.close),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _recentKeywords() {
    final keywords = ["Burger", "Sandwich", "Pizza", "Coffee"];

    return Wrap(
      spacing: 10,
      children: keywords
          .map(
            (e) => Chip(
              label: Text(e),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _restaurantTile(String name, String image, double rating) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.network(image, width: 55, height: 55, fit: BoxFit.cover),
      ),
      title: Text(name),
      subtitle: Row(
        children: [
          const Icon(Icons.star, color: Colors.orange, size: 16),
          const SizedBox(width: 4),
          Text(rating.toString()),
        ],
      ),
    );
  }

  Widget _popularFood() {
    return Row(
      children: [
        _foodCard(
          "European Pizza",
          "Uttora Coffee House",
          "https://images.unsplash.com/photo-1548365328-8b849e6f4f5a",
        ),
        const SizedBox(width: 12),
        _foodCard(
          "Buffalo Pizza",
          "Cafeno Coffee Club",
          "https://images.unsplash.com/photo-1594007654729-407eedc4be43",
        ),
      ],
    );
  }

  Widget _foodCard(String title, String subtitle, String image) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

const TextStyle _sectionTitle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.bold,
);
