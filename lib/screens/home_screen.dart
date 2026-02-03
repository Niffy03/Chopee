import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../services/location_services.dart';
import 'home_one.dart';
import 'shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Position? _position;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    try {
      final position = await LocationService.getCurrentLocation();

      // optional delay for smoother UX
      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _position = position;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    /// 1️⃣ Shimmer while loading
    if (_isLoading) {
      return const Scaffold(
        body: SafeArea(child: HomeShimmer()),
      );
    }

    /// 2️⃣ Error state
    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_off, size: 50),
                const SizedBox(height: 12),
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _loadLocation,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    /// 3️⃣ Real home content
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: HomeContent(position: _position!),
      ),
    );
  }
}
