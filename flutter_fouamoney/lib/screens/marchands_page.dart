import 'package:flutter/material.dart';

class MarchandsPage extends StatelessWidget {
  const MarchandsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Marchands", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barre de recherche
            TextField(
              decoration: InputDecoration(
                hintText: "Rechercher un marchand",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),

            // Catégories populaires
            const Text(
              "Catégories populaires",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryCard(Icons.restaurant, "Restaurants"),
                  _buildCategoryCard(Icons.shopping_cart, "Supermarchés"),
                  _buildCategoryCard(
                    Icons.local_gas_station,
                    "Stations-service",
                  ),
                  _buildCategoryCard(Icons.local_pharmacy, "Pharmacies"),
                  _buildCategoryCard(Icons.local_cafe, "Cafés"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Marchands à proximité
            const Text(
              "Marchands à proximité",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(
                        0xFF21C5A6,
                      ).withValues(alpha: 0.2 * 255),
                      child: const Icon(Icons.store, color: Color(0xFF21C5A6)),
                    ),
                    title: Text("Marchand ${index + 1}"),
                    subtitle: Text("Catégorie ${index % 5 + 1}"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Navigation vers la page du marchand
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(IconData icon, String label) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 10),
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF21C5A6), size: 30),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
