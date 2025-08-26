import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Échange de devises',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const EchangerPage(),
    );
  }
}

class EchangerPage extends StatefulWidget {
  const EchangerPage({super.key});

  @override
  State<EchangerPage> createState() => _EchangerPageState();
}

class _EchangerPageState extends State<EchangerPage> {
  final TextEditingController _montantController = TextEditingController();
  final TextEditingController _montantRecuController = TextEditingController();

  String _deviseSource = 'FCFA';
  String _deviseCible = 'USD';
  double _tauxChange = 0.0017;
  bool _enTraitement = false;
  bool _afficherDetailsTaux = false;

  final List<String> _devises = ['FCFA', 'USD', 'EUR', 'NGN', 'GHS', 'XOF'];

  final Map<String, double> _taux = {
    'FCFA_USD': 0.0017,
    'FCFA_EUR': 0.0015,
    'FCFA_NGN': 0.71,
    'FCFA_GHS': 0.011,
    'FCFA_XOF': 1.0,
    'USD_FCFA': 589.5,
    'EUR_FCFA': 655.3,
    'NGN_FCFA': 1.41,
    'GHS_FCFA': 90.91,
    'XOF_FCFA': 1.0,
  };

  @override
  void initState() {
    super.initState();
    _calculerTaux();
  }

  void _calculerTaux() {
    // ignore: unnecessary_brace_in_string_interps
    final cle = '${_deviseSource}_${_deviseCible}';
    setState(() {
      _tauxChange = _taux[cle] ?? 1.0;
      _calculerMontant();
    });
  }

  void _calculerMontant() {
    if (_montantController.text.isEmpty) return;

    final montant = double.tryParse(_montantController.text) ?? 0;
    final montantConverti = montant * _tauxChange;

    setState(() {
      _montantRecuController.text = _formaterMontant(montantConverti);
    });
  }

  String _formaterMontant(double montant) {
    if (_deviseCible == 'FCFA' || _deviseCible == 'XOF') {
      return NumberFormat('#,##0', 'fr').format(montant);
    }
    return NumberFormat('#,##0.00', 'fr').format(montant);
  }

  void _echangerDevises() {
    setState(() {
      final temp = _deviseSource;
      _deviseSource = _deviseCible;
      _deviseCible = temp;
      _calculerTaux();
    });
  }

  Future<void> _confirmerEchange() async {
    if (_montantController.text.isEmpty ||
        double.parse(_montantController.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un montant valide')),
      );
      return;
    }

    setState(() => _enTraitement = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _enTraitement = false);

    _afficherConfirmation();
  }

  void _afficherConfirmation() {
    final formatter = NumberFormat('#,##0', 'fr');
    final dateFormatee = DateFormat(
      'dd/MM/yyyy à HH:mm',
      'fr',
    ).format(DateTime.now());

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Échange confirmé'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• Montant envoyé: ${formatter.format(double.parse(_montantController.text))} $_deviseSource',
                ),
                Text(
                  '• Montant reçu: ${_montantRecuController.text} $_deviseCible',
                ),
                const SizedBox(height: 10),
                Text(
                  '• Taux appliqué: 1 $_deviseSource = ${_tauxChange.toStringAsFixed(6)} $_deviseCible',
                ),
                Text('• Frais: ${_calculerFrais().toStringAsFixed(0)} FCFA'),
                const SizedBox(height: 10),
                Text(
                  'Date: $dateFormatee',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Fermer'),
              ),
            ],
          ),
    );
  }

  double _calculerFrais() {
    final montant = double.parse(_montantController.text);
    final frais = montant * 0.015;
    return frais > 50 ? frais : 50;
  }

  @override
  void dispose() {
    _montantController.dispose();
    _montantRecuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Échange de devises'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Convertisseur FCFA',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _montantController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Montant à échanger',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.money),
                              suffixText: _deviseSource,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            onChanged: (value) => _calculerMontant(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: _deviseSource,
                          items:
                              _devises.map((devise) {
                                return DropdownMenuItem(
                                  value: devise,
                                  child: Text(devise),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _deviseSource = value!;
                              _calculerTaux();
                            });
                          },
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_vert, size: 30),
                      onPressed: _echangerDevises,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _montantRecuController,
                            readOnly: true,
                            decoration: InputDecoration(
                              labelText: 'Montant à recevoir',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.money),
                              suffixText: _deviseCible,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: _deviseCible,
                          items:
                              _devises.map((devise) {
                                return DropdownMenuItem(
                                  value: devise,
                                  child: Text(devise),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _deviseCible = value!;
                              _calculerTaux();
                            });
                          },
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(
                          () => _afficherDetailsTaux = !_afficherDetailsTaux,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '1 $_deviseSource = ${_tauxChange.toStringAsFixed(6)} $_deviseCible',
                              style: TextStyle(
                                color: Colors.blue[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Icon(
                              _afficherDetailsTaux
                                  ? Icons.expand_less
                                  : Icons.expand_more,
                              color: Colors.blue[700],
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_afficherDetailsTaux)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          children: [
                            Text(
                              'Taux actualisé le ${DateFormat('dd/MM/yyyy à HH:mm', 'fr').format(DateTime.now())}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Frais: 1.5% (minimum 50 FCFA)',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _enTraitement ? null : _confirmerEchange,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child:
                    _enTraitement
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                          'Confirmer l\'échange',
                          style: TextStyle(fontSize: 16),
                        ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Conversions populaires',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _creerOptionRapide('FCFA → USD', Icons.attach_money),
                _creerOptionRapide('FCFA → EUR', Icons.euro),
                _creerOptionRapide('USD → FCFA', Icons.money_off),
                _creerOptionRapide('FCFA → XOF', Icons.currency_exchange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _creerOptionRapide(String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        final parts = label.split(' → ');
        setState(() {
          _deviseSource = parts[0];
          _deviseCible = parts[1];
          _calculerTaux();
        });
      },
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
