import 'package:flutter/material.dart';

class DragCircleScreen extends StatefulWidget {
  const DragCircleScreen({super.key});

  @override
  State<DragCircleScreen> createState() => _DragCircleScreenState();
}

class _DragCircleScreenState extends State<DragCircleScreen> {
  double _x = 150;
  double _y = 300;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kéo hình tròn'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Positioned(
            left: _x - 50,
            top: _y - 50,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _x += details.delta.dx;
                  _y += details.delta.dy;
                });
              },
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'Kéo tôi',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
