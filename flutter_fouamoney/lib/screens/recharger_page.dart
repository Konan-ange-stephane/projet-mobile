import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RechargerPage extends StatefulWidget {
  const RechargerPage({super.key});

  @override
  State<RechargerPage> createState() => _RechargerPageState();
}

class _RechargerPageState extends State<RechargerPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedOperator = 'MTN';
  bool _isProcessing = false;
  final List<String> _operators = [
    'MTN',
    'Orange',
    'Nexttel',
    'Camtel',
    'YooMee',
  ];

  Future<void> _processRecharge() async {
    if (_phoneController.text.isEmpty || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    setState(() => _isProcessing = true);

    // Simulation de traitement
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isProcessing = false);

    // Afficher la confirmation
    _showConfirmationDialog();
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Rechargement réussi'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Opérateur: $_selectedOperator'),
                Text('Numéro: ${_phoneController.text}'),
                Text('Montant: ${_amountController.text} FCFA'),
                const SizedBox(height: 10),
                const Text('Votre rechargement a été effectué avec succès!'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recharger crédit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // Naviguer vers l'historique des rechargements
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Informations de rechargement',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _selectedOperator,
                      items:
                          _operators.map((operator) {
                            return DropdownMenuItem(
                              value: operator,
                              child: Text(operator),
                            );
                          }).toList(),
                      onChanged: (value) {
                        setState(() => _selectedOperator = value!);
                      },
                      decoration: const InputDecoration(
                        labelText: 'Opérateur',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.sim_card),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Numéro de téléphone',
                        hintText: '6XX XXX XXX',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(9),
                      ],
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Montant (FCFA)',
                        hintText: '500, 1000, 2000...',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.money),
                      ),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Montants prédéfinis',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
                  [500, 1000, 2000, 5000, 10000].map((amount) {
                    return ChoiceChip(
                      label: Text('$amount FCFA'),
                      selected: _amountController.text == amount.toString(),
                      onSelected: (selected) {
                        setState(() {
                          _amountController.text = amount.toString();
                        });
                      },
                    );
                  }).toList(),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _processRecharge,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child:
                    _isProcessing
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                          'Valider le rechargement',
                          style: TextStyle(fontSize: 16),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
