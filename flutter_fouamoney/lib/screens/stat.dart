import 'package:flutter/material.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F7),
      appBar: AppBar(
        title: const Text(
          'Statistiques',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF21C5A6),
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Activité mensuelle',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              height: 240,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  AnimatedBar(height: 80, month: "Jan"),
                  AnimatedBar(height: 120, month: "Fév"),
                  AnimatedBar(height: 60, month: "Mar"),
                  AnimatedBar(height: 150, month: "Avr"),
                  AnimatedBar(height: 100, month: "Mai"),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Analysez vos données pour améliorer vos performances.",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedBar extends StatefulWidget {
  final double height;
  final String month;

  const AnimatedBar({super.key, required this.height, required this.month});

  @override
  State<AnimatedBar> createState() => _AnimatedBarState();
}

class _AnimatedBarState extends State<AnimatedBar>
    with SingleTickerProviderStateMixin {
  double animatedHeight = 0;

  @override
  void initState() {
    super.initState();
    // Démarre l'animation après un court délai
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        animatedHeight = widget.height;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '${widget.height.toInt()}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutBack,
          height: animatedHeight / 2.5,
          width: 30,
          decoration: BoxDecoration(
            color: const Color(0xFF21C5A6),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 6),
        Text(widget.month),
      ],
    );
  }
}
