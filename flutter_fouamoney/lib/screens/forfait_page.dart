import 'package:flutter/material.dart';

class ForfaitPage extends StatelessWidget {
  const ForfaitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forfaits", style: TextStyle(color: Colors.white)),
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
                hintText: "Rechercher un opérateur",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),

            // Opérateurs
            const Text(
              "Opérateurs",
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
                _buildOperatorCard(
                  "Orange",
                  Icons.phone_android,
                  Colors.orange,
                ),
                _buildOperatorCard("Free", Icons.phone_android, Colors.red),
                _buildOperatorCard(
                  "Expresso",
                  Icons.phone_android,
                  Colors.blue,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Forfaits populaires
            const Text(
              "Forfaits populaires",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(
                        0xFF21C5A6,
                      ).withValues(alpha: 0.2 * 255),
                      child: Icon(
                        Icons.phone_android,
                        color: const Color(0xFF21C5A6),
                      ),
                    ),
                    title: Text("Forfait ${index + 1}"),
                    subtitle: Text(_getForfaitDescription(index)),
                    trailing: Text(
                      "${(index + 1) * 1000} FCFA",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF21C5A6),
                      ),
                    ),
                    onTap: () {
                      // Navigation vers les détails du forfait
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

  Widget _buildOperatorCard(String name, IconData icon, Color color) {
    return Card(
      child: InkWell(
        onTap: () {
          // Navigation vers les forfaits de l'opérateur
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  String _getForfaitDescription(int index) {
    switch (index) {
      case 0:
        return "1 Go Internet + 30 min d'appels";
      case 1:
        return "2 Go Internet + 60 min d'appels";
      case 2:
        return "5 Go Internet + 120 min d'appels";
      case 3:
        return "10 Go Internet + 200 min d'appels";
      case 4:
        return "20 Go Internet + 300 min d'appels";
      default:
        return "Description du forfait";
    }
  }
}
