import 'package:flutter/material.dart';

class HistoriquePage extends StatelessWidget {
  const HistoriquePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Historique des transactions",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: 0, // Pour l'instant, pas de transactions
        itemBuilder: (context, index) {
          return const Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xFF21C5A6),
                child: Icon(Icons.send, color: Colors.white),
              ),
              title: Text('Transaction'),
              subtitle: Text('Date'),
              trailing: Text('Montant'),
            ),
          );
        },
      ),
    );
  }
}
