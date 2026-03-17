import 'package:flutter/material.dart';

class PointerEventsScreen extends StatefulWidget {
  const PointerEventsScreen({super.key});

  @override
  State<PointerEventsScreen> createState() => _PointerEventsScreenState();
}

class _PointerEventsScreenState extends State<PointerEventsScreen> {
  double _x = 0;
  double _y = 0;
  bool _touched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pointer Events'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              _touched
                  ? 'Tọa độ: x = ${_x.toStringAsFixed(1)}, y = ${_y.toStringAsFixed(1)}'
                  : 'Chạm vào vùng bên dưới để xem tọa độ',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Listener(
              onPointerMove: (event) {
                setState(() {
                  _x = event.position.dx;
                  _y = event.position.dy;
                  _touched = true;
                });
              },
              onPointerDown: (event) {
                setState(() {
                  _x = event.position.dx;
                  _y = event.position.dy;
                  _touched = true;
                });
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  border: Border.all(color: Colors.teal, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'Chạm vào đây',
                    style: TextStyle(fontSize: 18, color: Colors.teal),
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
