import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import '../main.dart';

class EnvoyerPage extends StatefulWidget {
  const EnvoyerPage({super.key});

  @override
  State<EnvoyerPage> createState() => _EnvoyerPageState();
}

class _EnvoyerPageState extends State<EnvoyerPage> {
  final _logger = Logger('EnvoyerPage');
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedContact = '';
  bool _isLoading = false;
  double _transferFee = 0.0;

  final List<Map<String, dynamic>> _recentContacts = [
    {'name': 'Aliou Diallo', 'phone': '7712345678', 'avatar': 'A'},
    {'name': 'Fatou Ndiaye', 'phone': '7612345678', 'avatar': 'F'},
    {'name': 'Papa Sow', 'phone': '7012345678', 'avatar': 'P'},
  ];

  @override
  void initState() {
    super.initState();
    // Récupérer les informations passées en argument
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        if (args.containsKey('phone')) {
          _phoneController.text = args['phone'] as String;
        }
        if (args.containsKey('amount')) {
          final amount = args['amount'] as double;
          _amountController.text = amount.toString();
          _calculateFee();
        }
      }
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _calculateFee() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    setState(() {
      _transferFee = amount * 0.01; // 1% de frais
    });
  }

  Future<void> _sendMoney() async {
    try {
      if (!_formKey.currentState!.validate()) return;

      final amount = double.tryParse(_amountController.text) ?? 0;
      final totalAmount = amount + _transferFee;

      if (totalAmount > BalanceManager.balance) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Solde insuffisant'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() => _isLoading = true);

      // Simulation d'envoi
      await Future.delayed(const Duration(seconds: 2));

      // Mise à jour du solde global
      BalanceManager.updateBalance(BalanceManager.balance - totalAmount);

      if (!mounted) return;

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_amountController.text} XOF envoyés à ${_selectedContact.isNotEmpty ? _selectedContact : _phoneController.text}',
          ),
          backgroundColor: Colors.green,
        ),
      );
      _amountController.clear();
      _phoneController.clear();
      setState(() => _selectedContact = '');
    } catch (e) {
      _logger.severe('Erreur lors de l\'envoi d\'argent', e);
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Une erreur est survenue lors de l\'envoi'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Envoyer de l'argent",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Section contacts récents
              const Text(
                'Contacts récents',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _recentContacts.length,
                  itemBuilder: (context, index) {
                    final contact = _recentContacts[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedContact = contact['name'];
                          _phoneController.text = contact['phone'];
                        });
                      },
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 10),
                        child: Column(
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFF21C5A6),
                              child: Text(
                                contact['avatar'],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              contact['name'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Divider(height: 30),

              // Formulaire d'envoi
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: 'Numéro de téléphone',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon:
                      _phoneController.text.isNotEmpty
                          ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _phoneController.clear();
                              setState(() => _selectedContact = '');
                            },
                          )
                          : null,
                ),
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un numéro de téléphone';
                  }
                  if (value.length != 10) {
                    return 'Le numéro doit contenir 10 chiffres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _amountController,
                decoration: InputDecoration(
                  labelText: 'Montant (XOF)',
                  prefixIcon: const Icon(Icons.money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => _calculateFee(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un montant';
                  }
                  final amount = double.tryParse(value) ?? 0;
                  if (amount < 500) {
                    return 'Le montant minimum est de 500 XOF';
                  }
                  if (amount > 1000000) {
                    return 'Le montant maximum est de 1 000 000 XOF';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text('Frais de transfert: '),
                  Text(
                    '${_transferFee.toStringAsFixed(0)} XOF',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isLoading ? null : _sendMoney,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF21C5A6),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child:
                    _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Envoyer', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 20),
              const Text(
                'Options avancées',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.schedule, color: Color(0xFF21C5A6)),
                title: const Text('Programmer un virement'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Implémentez la programmation de virement
                },
              ),
              ListTile(
                leading: const Icon(Icons.repeat, color: Color(0xFF21C5A6)),
                title: const Text('Virement récurrent'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Implémentez les virements récurrents
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
