import 'package:flutter/material.dart';

class FacturesPage extends StatelessWidget {
  const FacturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Paiement de factures",
          style: TextStyle(color: Colors.white),
        ),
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
                hintText: "Rechercher un fournisseur",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),

            // Factures récentes
            const Text(
              "Factures récentes",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(
                        0xFF21C5A6,
                      ).withValues(alpha: 0.2 * 255),
                      child: Icon(
                        _getProviderIcon(index),
                        color: const Color(0xFF21C5A6),
                      ),
                    ),
                    title: Text(_getProviderName(index)),
                    subtitle: Text("Facture #${1000 + index}"),
                    trailing: Text(
                      "${(index + 1) * 5000} FCFA",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF21C5A6),
                      ),
                    ),
                    onTap: () {
                      // Navigation vers la page de paiement
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Catégories de factures
            const Text(
              "Catégories",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.1,
              children: [
                _buildCategoryCard(Icons.lightbulb, "Électricité"),
                _buildCategoryCard(Icons.water_drop, "Eau"),
                _buildCategoryCard(Icons.phone, "Téléphone"),
                _buildCategoryCard(Icons.tv, "TV/Internet"),
                _buildCategoryCard(Icons.school, "Éducation"),
                _buildCategoryCard(Icons.local_hospital, "Santé"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(IconData icon, String label) {
    return Card(
      child: InkWell(
        onTap: () {
          // Navigation vers la catégorie
        },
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

  IconData _getProviderIcon(int index) {
    switch (index) {
      case 0:
        return Icons.lightbulb;
      case 1:
        return Icons.water_drop;
      case 2:
        return Icons.phone;
      default:
        return Icons.receipt;
    }
  }

  String _getProviderName(int index) {
    switch (index) {
      case 0:
        return "CIE";
      case 1:
        return "SODECI";
      case 2:
        return "Orange";
      default:
        return "Fournisseur";
    }
  }
}
