import 'package:flutter/material.dart';

class AssistancePage extends StatelessWidget {
  const AssistancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assistance", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact rapide
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Besoin d'aide ?",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildContactButton(
                          context,
                          Icons.phone,
                          "Appeler",
                          () {},
                        ),
                        _buildContactButton(context, Icons.chat, "Chat", () {}),
                        _buildContactButton(
                          context,
                          Icons.email,
                          "Email",
                          () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // FAQ
            const Text(
              "Questions fréquentes",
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
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(
                        0xFF21C5A6,
                      ).withValues(alpha: 0.2 * 255),
                      child: Icon(
                        Icons.help_outline,
                        color: const Color(0xFF21C5A6),
                      ),
                    ),
                    title: Text(_getFAQQuestion(index)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(_getFAQAnswer(index)),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Tutoriels
            const Text(
              "Tutoriels",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.42005,
              children: [
                _buildTutorialCard("Comment envoyer de l'argent", Icons.send),
                _buildTutorialCard(
                  "Comment recharger mon compte",
                  Icons.add_circle,
                ),
                _buildTutorialCard("Comment payer une facture", Icons.receipt),
                _buildTutorialCard(
                  "Comment utiliser le QR Code",
                  Icons.qr_code,
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildContactButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color(
              0xFF21C5A6,
            ).withValues(alpha: 0.2 * 255),
            child: Icon(icon, color: const Color(0xFF21C5A6)),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildTutorialCard(String title, IconData icon) {
    return Card(
      child: InkWell(
        onTap: () {
          // Navigation vers le tutoriel
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF21C5A6), size: 30),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getFAQQuestion(int index) {
    switch (index) {
      case 0:
        return "Comment créer un compte ?";
      case 1:
        return "Comment envoyer de l'argent ?";
      case 2:
        return "Comment recharger mon compte ?";
      case 3:
        return "Comment payer une facture ?";
      case 4:
        return "Comment contacter le support ?";
      default:
        return "Question";
    }
  }

  String _getFAQAnswer(int index) {
    switch (index) {
      case 0:
        return "Pour créer un compte, téléchargez l'application, cliquez sur 'S'inscrire' et suivez les instructions.";
      case 1:
        return "Pour envoyer de l'argent, cliquez sur 'Envoyer', entrez le numéro du destinataire et le montant.";
      case 2:
        return "Pour recharger votre compte, cliquez sur 'Recharger' et choisissez votre opérateur.";
      case 3:
        return "Pour payer une facture, cliquez sur 'Factures' et sélectionnez le fournisseur.";
      case 4:
        return "Vous pouvez nous contacter par téléphone, chat ou email depuis cette page.";
      default:
        return "Réponse";
    }
  }
}
