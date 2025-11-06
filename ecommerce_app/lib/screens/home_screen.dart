// Part 1: Imports
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart'; // 1. ADD THIS IMPORT
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/widgets/product_card.dart';

// Part 2: Widget Definition
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Commerce Home'),
        actions: [
          // Logout Button
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              // The AuthWrapper will automatically navigate to the LoginScreen
            },
          ),
        ],
      ),

      // This is the main content of the screen
      body: StreamBuilder<QuerySnapshot>(
        // 2. This is our query to Firestore
        stream: FirebaseFirestore.instance
            .collection('products')
            .orderBy('createdAt', descending: true) // 3. Show newest first
            .snapshots(),

        // 4. The builder runs every time new data arrives from the stream
        builder: (context, snapshot) {
          // 5. STATE 1: While data is loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 6. STATE 2: If an error occurs
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // 7. STATE 3: If there's no data (or no products)
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No products found. Add some in the Admin Panel!'),
            );
          }

          // 8. STATE 4: We have data!
          // Get the list of product documents from the snapshot
          final products = snapshot.data!.docs;

          // 9. Use GridView.builder for a 2-column grid
          return GridView.builder(
            padding: const EdgeInsets.all(10.0),

            // 10. This configures the grid
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 columns
              crossAxisSpacing: 10, // Horizontal space between cards
              mainAxisSpacing: 10, // Vertical space between cards
              childAspectRatio: 3 / 4, // Makes cards taller than wide
            ),

            itemCount: products.length,
            itemBuilder: (context, index) {
              // 11. Get the data for one product
              final productDoc = products[index];
              final productData = productDoc.data() as Map<String, dynamic>;

              // 12. Return our custom ProductCard widget!
              return ProductCard(
                // Use .get() for safer data access, providing a default value
                productName: productData['name'] ?? 'No Name',
                price: (productData['price'] as num?)?.toDouble() ?? 0.0,
                imageUrl: productData['imageUrl'] ?? '',
                // 2. ADD THE onTap CALLBACK
                onTap: () {
                  // 3. Navigate to the detail screen on tap
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailScreen(
                        // 4. Pass the product data and ID
                        productData: productData,
                        productId: productDoc.id,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
