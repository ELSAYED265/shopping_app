// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:shopping_app/ProductCard.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Products'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Handle cart icon press
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured Products - PageView
            SizedBox(
              height: 200,
              child: PageView(
                children: [
                  Image.network(
                    'https://picsum.photos/id/1015/600/200',
                    fit: BoxFit.cover,
                  ),
                  Image.network(
                    'https://picsum.photos/id/1016/600/200',
                    fit: BoxFit.cover,
                  ),
                  Image.network(
                    'https://picsum.photos/id/1018/600/200',
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),

            // All Products Section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Browse All Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 8,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final imageId = (index % 100) + 10; // Safe IDs for Picsum
                return ProductCard(
                  title: 'Product ${index + 1}',
                  imageUrl: 'https://picsum.photos/id/$imageId/200/300',
                );
              },
            ),

            // Hot Offers Section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Hot Offers',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: 5,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final offerId = (index % 100) + 200; // Safe IDs
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: SizedBox(
                      width: 300,
                      child: Row(
                        children: [
                          Image.network(
                            'https://picsum.photos/id/$offerId/150/150',
                            width: 100,
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('Hot Offer ${index + 1} Description'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
