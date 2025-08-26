import 'package:flutter/material.dart';
import '../main.dart';

class EpargnePage extends StatefulWidget {
  const EpargnePage({super.key});

  @override
  State<EpargnePage> createState() => _EpargnePageState();
}

class _EpargnePageState extends State<EpargnePage> {
  double _savingsBalance = 50000.0; // Solde initial d'épargne
  final TextEditingController _amountController = TextEditingController();

  void _showDepositDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Déposer de l\'argent'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Montant (XOF)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                final amount = double.tryParse(_amountController.text) ?? 0;
                if (amount > 0 && amount <= BalanceManager.balance) {
                  setState(() {
                    _savingsBalance += amount;
                    BalanceManager.updateBalance(
                      BalanceManager.balance - amount,
                    );
                  });
                  Navigator.pop(context);
                  _amountController.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Dépôt de ${amount.toStringAsFixed(0)} XOF effectué',
                      ),
                      backgroundColor: const Color(0xFF21C5A6),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Montant invalide ou solde insuffisant'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('Déposer'),
            ),
          ],
        );
      },
    );
  }

  void _showWithdrawDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Retirer de l\'argent'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Montant (XOF)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                final amount = double.tryParse(_amountController.text) ?? 0;
                if (amount > 0 && amount <= _savingsBalance) {
                  setState(() {
                    _savingsBalance -= amount;
                    BalanceManager.updateBalance(
                      BalanceManager.balance + amount,
                    );
                  });
                  Navigator.pop(context);
                  _amountController.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Retrait de ${amount.toStringAsFixed(0)} XOF effectué',
                      ),
                      backgroundColor: const Color(0xFF21C5A6),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Montant invalide ou solde insuffisant'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('Retirer'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Épargne", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF21C5A6),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Solde total
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "SOLDE TOTAL",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "XOF ${_savingsBalance.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionButton(
                          context,
                          Icons.add,
                          "Déposer",
                          _showDepositDialog,
                        ),
                        _buildActionButton(
                          context,
                          Icons.remove,
                          "Retirer",
                          _showWithdrawDialog,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Plans d'épargne
            const Text(
              "Plans d'épargne",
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
                      backgroundColor: const Color(0xFF21C5A6).withOpacity(0.2),
                      child: Icon(
                        _getPlanIcon(index),
                        color: const Color(0xFF21C5A6),
                      ),
                    ),
                    title: Text(_getPlanName(index)),
                    subtitle: Text(_getPlanDescription(index)),
                    trailing: Text(
                      "${(index + 1) * 5}%",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF21C5A6),
                      ),
                    ),
                    onTap: () {
                      // Navigation vers les détails du plan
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

  Widget _buildActionButton(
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
            backgroundColor: const Color(0xFF21C5A6).withOpacity(0.2),
            child: Icon(icon, color: const Color(0xFF21C5A6)),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  IconData _getPlanIcon(int index) {
    switch (index) {
      case 0:
        return Icons.savings;
      case 1:
        return Icons.account_balance;
      case 2:
        return Icons.trending_up;
      default:
        return Icons.savings;
    }
  }

  String _getPlanName(int index) {
    switch (index) {
      case 0:
        return "Épargne Simple";
      case 1:
        return "Épargne Pro";
      case 2:
        return "Épargne Business";
      default:
        return "Plan d'épargne";
    }
  }

  String _getPlanDescription(int index) {
    switch (index) {
      case 0:
        return "Épargnez sans engagement";
      case 1:
        return "Taux d'intérêt avantageux";
      case 2:
        return "Solution pour entreprises";
      default:
        return "Description du plan";
    }
  }
}
