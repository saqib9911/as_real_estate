import 'package:flutter/material.dart';

void main() {
  runApp(const RealEstateApp());
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'A&S Real Estate',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1), // Professional Indigo
          secondary: const Color(0xFFFFC107), // Yellow Accent
          surface: const Color(0xFFF9FAFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FAFC),
        useMaterial3: true,
        textTheme: TextTheme(
          displayLarge: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
          titleMedium: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87),
          bodyMedium: const TextStyle(fontSize: 14, color: Colors.grey),
          bodySmall: TextStyle(fontSize: 12, color: Colors.grey[700]),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF0D47A1), size: 28),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('A&S Real Estate', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xFF0D47A1))),
                  Text('Islamabad, Pakistan', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black87),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Find your dream\nproperty today',
                style: Theme.of(context).textTheme.displayLarge,
              ),
            ),
            const SizedBox(height: 24),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Sector (e.g. F-11, DHA, Bahria...)',
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Featured Listings Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Featured Properties', style: Theme.of(context).textTheme.titleMedium),
                  TextButton(
                    onPressed: () {},
                    child: const Text('See All', style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Property Card 1
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: PropertyCard(
                title: '5 Marla Modern House',
                location: 'DHA Phase 2, Islamabad',
                price: 'PKR 3.2 Crore',
                beds: 4,
                baths: 5,
                imageUrl: 'https://images.unsplash.com/photo-1580587771525-7819dd369ed9?q=80&w=600',
              ),
            ),
            const SizedBox(height: 24),

            // Property Card 2
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: PropertyCard(
                title: '1 Kanal Luxury Villa',
                location: 'Sector F-7/2, Islamabad',
                price: 'PKR 14.5 Crore',
                beds: 6,
                baths: 7,
                imageUrl: 'https://images.unsplash.com/photo-1613977257363-b901655b3ea9?q=80&w=600',
              ),
            ),
            const SizedBox(height: 24),

            // Property Card 3
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: PropertyCard(
                title: 'Cosy 3 Bed Apartment',
                location: 'E-11, Islamabad',
                price: 'PKR 1.8 Crore',
                beds: 3,
                baths: 3,
                imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=600',
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFFFFC107),
        foregroundColor: const Color(0xFF0D47A1),
        icon: const Icon(Icons.phone),
        label: const Text('Contact A&S', style: TextStyle(fontWeight: FontWeight.w600)),
        elevation: 4,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF0D47A1),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_outline), activeIcon: Icon(Icons.bookmark), label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final String title;
  final String location;
  final String price;
  final int beds;
  final int baths;
  final String imageUrl;

  const PropertyCard({
    super.key,
    required this.title,
    required this.location,
    required this.price,
    required this.beds,
    required this.baths,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Property Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.indigo[100],
                child: const Center(child: Icon(Icons.image_not_supported, size: 50, color: Colors.indigo)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(price, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xFF0D47A1))),
                    const Icon(Icons.bookmark_outline, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(location, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: Color(0xFFF0F0F0)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    PropertyInfoItem(icon: Icons.king_bed_outlined, label: '$beds Beds'),
                    PropertyInfoItem(icon: Icons.bathtub_outlined, label: '$baths Baths'),
                    const PropertyInfoItem(icon: Icons.square_foot, label: 'Available'),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PropertyInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const PropertyInfoItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF0D47A1)),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}