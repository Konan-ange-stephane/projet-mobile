import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'screens/cartes_page.dart';
import 'screens/recevoir_page.dart';
import 'screens/marchands_page.dart';
import 'screens/factures_page.dart';
import 'screens/epargne_page.dart';
import 'screens/forfait_page.dart';
import 'screens/assistance_page.dart';
import 'screens/envoyer_page.dart';
import 'screens/echanger_page.dart';
import 'screens/recharger_page.dart';
import 'screens/auth_page.dart';
import 'screens/stat_page.dart';
import 'screens/historique_page.dart';

// Configuration du logger
final _logger = Logger('FouaMoney');

void main() {
  // Configuration du logging
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    debugPrint('${record.level.name}: ${record.time}: ${record.message}');
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wave Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/auth',
      routes: {
        '/auth': (context) => const AuthPage(),
        '/': (context) => const HomePage(),
        '/cartes': (context) => const CartesPage(),
        '/envoyer': (context) => const EnvoyerPage(),
        '/recevoir': (context) => const RecevoirPage(),
        '/echanger': (context) => const EchangerPage(),
        '/recharger': (context) => const RechargerPage(),
        '/epargne': (context) => const EpargnePage(),
        '/forfait': (context) => const ForfaitPage(),
        '/assistance': (context) => const AssistancePage(),
        '/marchands': (context) => const MarchandsPage(),
        '/factures': (context) => const FacturesPage(),
        '/historique': (context) => const HistoriquePage(),
      },
    );
  }
}

// Gestionnaire de solde global
class BalanceManager {
  static double _balance = 125000.0;
  static final List<Function(double)> _listeners = [];

  static double get balance => _balance;

  static void updateBalance(double newBalance) {
    try {
      if (newBalance < 0) {
        _logger.warning('Tentative de mettre un solde négatif');
        return;
      }
      _balance = newBalance;
      for (var listener in _listeners) {
        try {
          listener(_balance);
        } catch (e) {
          _logger.severe('Erreur dans le listener', e);
        }
      }
    } catch (e) {
      _logger.severe('Erreur lors de la mise à jour du solde', e);
    }
  }

  static void addListener(Function(double) listener) {
    if (!_listeners.contains(listener)) {
      _listeners.add(listener);
    }
  }

  static void removeListener(Function(double) listener) {
    _listeners.remove(listener);
  }
}

// Page d'accueil
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  double _balance = BalanceManager.balance;

  @override
  void initState() {
    super.initState();
    BalanceManager.addListener(_onBalanceChanged);
  }

  @override
  void dispose() {
    BalanceManager.removeListener(_onBalanceChanged);
    super.dispose();
  }

  void _onBalanceChanged(double newBalance) {
    setState(() {
      _balance = newBalance;
    });
  }

  void updateBalance(double newBalance) {
    BalanceManager.updateBalance(newBalance);
  }

  void sendMoney(double amount) {
    if (amount <= _balance) {
      setState(() {
        _balance -= amount;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Transfert de ${amount.toStringAsFixed(0)} XOF effectué',
          ),
          backgroundColor: const Color(0xFF21C5A6),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Solde insuffisant'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF21C5A6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: _buildServiceGrid(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Icon(Icons.menu, color: Colors.white),
              Text(
                "FouaMoney",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.notifications, color: Colors.white),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text(
                  "SOLDE DISPONIBLE",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Text(
                  "XOF ${_balance.toStringAsFixed(0)}",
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
                      Icons.arrow_upward,
                      "Envoyer",
                      '/envoyer',
                    ),
                    _buildActionButton(
                      context,
                      Icons.arrow_downward,
                      "Recevoir",
                      '/recevoir',
                    ),
                    _buildActionButton(
                      context,
                      Icons.swap_horiz,
                      "Échanger",
                      '/echanger',
                    ),
                    _buildActionButton(
                      context,
                      Icons.mobile_friendly,
                      "Recharger",
                      '/recharger',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    IconData icon,
    String label,
    String route,
  ) {
    return InkWell(
      onTap: () {
        if (route == '/envoyer') {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              String phoneNumber = '';
              double amount = 0;
              return AlertDialog(
                title: const Text('Envoyer de l\'argent'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Numéro du destinataire',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      onChanged: (value) {
                        phoneNumber = value;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Montant (XOF)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        amount = double.tryParse(value) ?? 0;
                      },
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
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        route,
                        arguments: {'phone': phoneNumber, 'amount': amount},
                      );
                    },
                    child: const Text('Continuer'),
                  ),
                ],
              );
            },
          );
        } else {
          Navigator.pushNamed(context, route);
        }
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color(
              0xFF21C5A6,
            ).withAlpha(51), // 0.2 * 255 = 51
            child: Icon(icon, color: const Color(0xFF21C5A6)),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildServiceGrid() {
    final services = [
      {'icon': Icons.store, 'label': 'Marchands', 'route': '/marchands'},
      {'icon': Icons.credit_card, 'label': 'Paiements', 'route': '/cartes'},
      {'icon': Icons.receipt, 'label': 'Factures', 'route': '/factures'},
      {'icon': Icons.savings, 'label': 'Épargne', 'route': '/epargne'},
      {'icon': Icons.phone_android, 'label': 'Forfait', 'route': '/forfait'},
      {'icon': Icons.help, 'label': 'Assistance', 'route': '/assistance'},
      {'icon': Icons.history, 'label': 'Historique', 'route': '/historique'},
      {'icon': Icons.more_horiz, 'label': 'Plus', 'route': '/plus'},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.9,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap:
              () => Navigator.pushNamed(
                context,
                services[index]['route'] as String,
              ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: const Color(
                  0xFF21C5A6,
                ).withValues(alpha: 0.2 * 255),
                child: Icon(
                  services[index]['icon'] as IconData,
                  color: const Color(0xFF21C5A6),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                services[index]['label'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Navigation principale
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const CartesPage(),
    const FacturesPage(),
    const Stat(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Cartes',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Factures'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stat'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF21C5A6),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
