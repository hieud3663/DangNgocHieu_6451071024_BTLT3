import 'package:flutter/material.dart';

class GestureGridScreen extends StatefulWidget {
  const GestureGridScreen({super.key});

  @override
  State<GestureGridScreen> createState() => _GestureGridScreenState();
}

class _GestureGridScreenState extends State<GestureGridScreen> {
  final List<Color> _colors = List.generate(9, (_) => Colors.teal.shade100);

  static const List<Color> _palette = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.cyan,
    Colors.blue,
    Colors.purple,
    Colors.pink,
    Colors.brown,
  ];

  void _onTap(int index) {
    setState(() {
      _colors[index] =
          _colors[index] == Colors.teal.shade100 ? _palette[index] : Colors.teal.shade100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gesture Grid'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: GridView.count(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            children: List.generate(9, (index) {
              return GestureDetector(
                onTap: () => _onTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: _colors[index],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
