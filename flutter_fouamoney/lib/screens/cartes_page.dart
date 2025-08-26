import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CartesPage extends StatefulWidget {
  const CartesPage({super.key});

  @override
  State<CartesPage> createState() => _CartesPageState();
}

class _CartesPageState extends State<CartesPage> {
  String _qrData = "wave://user/12345";
  bool _showQr = true;
  double _qrSize = 200;

  final GlobalKey _qrKey = GlobalKey();

  final List<Map<String, dynamic>> _quickActions = [
    {"icon": Icons.send, "label": "Envoie", "color": Colors.green},
    {"icon": Icons.request_page, "label": "Demande", "color": Colors.blue},
    {"icon": Icons.swap_horiz, "label": "Convertir", "color": Colors.orange},
    {"icon": Icons.history, "label": "Historique", "color": Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon QR Code", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: _shareQrCode),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Carte virtuelle
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const ListTile(
                      leading: Icon(
                        Icons.credit_card,
                        color: Color(0xFF21C5A6),
                      ),
                      title: Text("Carte Wave"),
                      subtitle: Text("•••• •••• •••• 1234"),
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text("Afficher QR Code"),
                      value: _showQr,
                      activeColor: const Color(0xFF21C5A6),
                      onChanged: (value) => setState(() => _showQr = value),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // QR Code avec options
            if (_showQr) ...[
              GestureDetector(
                onTap:
                    () => setState(() => _qrSize = _qrSize == 200 ? 250 : 200),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _qrSize,
                  height: _qrSize,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFF21C5A6),
                      width: 2,
                    ),
                  ),
                  child: RepaintBoundary(
                    key: _qrKey,
                    child: QrImageView(
                      data: _qrData,
                      version: QrVersions.auto,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: Color(0xFF21C5A6),
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Scannez pour recevoir des paiements",
                style: TextStyle(color: Colors.grey[600], fontSize: 16),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: _copyQrData,
                    tooltip: "Copier l'identifiant",
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: _refreshQrCode,
                    tooltip: "Générer nouveau code",
                  ),
                  IconButton(
                    icon: const Icon(Icons.download),
                    onPressed: _saveQrImage,
                    tooltip: "Télécharger QR",
                  ),
                ],
              ),
            ],

            const SizedBox(height: 30),

            // Actions rapides
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Actions rapides",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.17,
              ),
              itemCount: _quickActions.length,
              itemBuilder: (context, index) {
                final action = _quickActions[index];
                return _buildQuickAction(
                  action["icon"] as IconData,
                  action["label"] as String,
                  action["color"] as Color,
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label, Color color) {
    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _handleQuickAction(label),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: color.withAlpha((0.2 * 255).round()),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 19),
              ),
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

  void _handleQuickAction(String action) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Action: $action")));
  }

  void _shareQrCode() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Fonctionnalité de partage")));
  }

  void _copyQrData() async {
    await Clipboard.setData(ClipboardData(text: _qrData));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Identifiant copié")));
  }

  void _refreshQrCode() {
    setState(() {
      _qrData = "wave://user/${DateTime.now().millisecondsSinceEpoch}";
    });
  }

  void _saveQrImage() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("QR code sauvegardé")));
  }
}
