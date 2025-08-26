import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';

class RecevoirPage extends StatefulWidget {
  const RecevoirPage({super.key});

  @override
  State<RecevoirPage> createState() => _RecevoirPageState();
}

class _RecevoirPageState extends State<RecevoirPage> {
  final String walletAddress = "0x71C7656EC7ab88b098defB751B7401B5f6d8976F";
  double amountToReceive = 0.0;
  String paymentNote = "";
  bool isGeneratingInvoice = false;

  Future<void> _shareWalletAddress() async {
    await Share.share(
      'Voici mon adresse pour recevoir des paiements: $walletAddress\nMontant: $amountToReceive ${amountToReceive > 0 ? "XAF" : ""}',
      subject: 'Mon adresse de portefeuille',
    );
  }

  Future<void> _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: walletAddress));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Adresse copiée dans le presse-papier!')),
    );
  }

  void _generateInvoice() {
    setState(() {
      isGeneratingInvoice = true;
    });

    // Simuler une génération de facture
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isGeneratingInvoice = false;
      });
      _showInvoiceDialog();
    });
  }

  void _showInvoiceDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Facture générée'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                QrImageView(
                  data:
                      '$walletAddress?amount=$amountToReceive&note=$paymentNote',
                  version: QrVersions.auto,
                  size: 150.0,
                ),
                const SizedBox(height: 16),
                Text('Montant: $amountToReceive XAF'),
                if (paymentNote.isNotEmpty) Text('Note: $paymentNote'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Fermer'),
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: _shareWalletAddress,
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recevoir de l\'argent'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // Navigation vers l'historique des transactions reçues
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Votre adresse de réception',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      walletAddress,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.copy, size: 18),
                          label: const Text('Copier'),
                          onPressed: _copyToClipboard,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.share, size: 18),
                          label: const Text('Partager'),
                          onPressed: _shareWalletAddress,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Créer une demande de paiement',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Montant à recevoir (XAF)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.money),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  amountToReceive = double.tryParse(value) ?? 0.0;
                });
              },
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Note (optionnel)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.note),
              ),
              onChanged: (value) {
                setState(() {
                  paymentNote = value;
                });
              },
              maxLength: 100,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: amountToReceive > 0 ? _generateInvoice : null,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child:
                  isGeneratingInvoice
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                        'Générer une facture',
                        style: TextStyle(fontSize: 16),
                      ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 15),
            const Text(
              'Autres options',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.5,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildOptionButton(
                  icon: Icons.qr_code,
                  label: 'QR Code personnel',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => Scaffold(
                              appBar: AppBar(title: const Text('Mon QR Code')),
                              body: Center(
                                child: QrImageView(
                                  data: walletAddress,
                                  version: QrVersions.auto,
                                  size: 250.0,
                                ),
                              ),
                            ),
                      ),
                    );
                  },
                ),
                _buildOptionButton(
                  icon: Icons.request_page,
                  label: 'Demande de paiement',
                  onTap: () {
                    // Implémenter la logique de demande de paiement
                  },
                ),
                _buildOptionButton(
                  icon: Icons.link,
                  label: 'Lien de paiement',
                  onTap: () {
                    // Implémenter la génération de lien
                  },
                ),
                _buildOptionButton(
                  icon: Icons.email,
                  label: 'Envoyer par email',
                  onTap: () {
                    // Implémenter l'envoi par email
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF21C5A6), size: 20),
              const SizedBox(height: 2),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 10),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
