import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class CardStackScreen extends StatelessWidget {
  const CardStackScreen({super.key});

  static const List<({Color color, double width, double top})> _cards = [
    (color: Colors.red, width: 220, top: 20),
    (color: Colors.green, width: 230, top: 40),
    (color: Colors.blue, width: 240, top: 60),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Card Stack")),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            for (final card in _cards)
              Positioned(
                top: card.top,
                child: Card(
                  elevation: 8,
                  color: card.color,
                  child: SizedBox(width: card.width, height: 300),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
