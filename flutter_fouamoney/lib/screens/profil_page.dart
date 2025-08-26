import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Photo de profil
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFF21C5A6),
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    color: const Color(0xFF21C5A6),
                    onPressed: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Text(
              "Jean Dupont",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text(
              "+225 07 12 34 56 78",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Section informations
            _buildSectionTitle("Informations personnelles"),
            _buildProfileItem(Icons.person, "Nom complet", "Jean Dupont"),
            _buildProfileItem(Icons.email, "Email", "jean.dupont@example.com"),
            _buildProfileItem(Icons.location_on, "Adresse", "Abidjan, Cocody"),

            _buildSectionTitle("Sécurité"),
            _buildProfileItem(
              Icons.lock,
              "Mot de passe",
              "••••••••",
              hasAction: true,
            ),
            _buildProfileItem(
              Icons.fingerprint,
              "Authentification",
              "Activée",
              hasAction: true,
            ),

            _buildSectionTitle("Préférences"),
            SwitchListTile(
              title: const Text("Notifications"),
              value: true,
              activeColor: const Color(0xFF21C5A6),
              onChanged: (value) {},
            ),

            // Bouton de déconnexion
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[50],
                    foregroundColor: Colors.red,
                  ),
                  onPressed: () => _showLogoutDialog(context),
                  child: const Text("Déconnexion"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem(
    IconData icon,
    String label,
    String value, {
    bool hasAction = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF21C5A6)),
      title: Text(label),
      subtitle: Text(value),
      trailing: hasAction ? const Icon(Icons.chevron_right) : null,
      onTap: hasAction ? () {} : null,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (BuildContext dialogContext) => AlertDialog(
            title: const Text("Déconnexion"),
            content: const Text("Voulez-vous vraiment vous déconnecter ?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text("Annuler"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.pop(dialogContext);
                  // Ajouter la logique de déconnexion ici
                },
                child: const Text(
                  "Déconnexion",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }
}
