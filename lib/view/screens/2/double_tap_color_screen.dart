import 'package:flutter/material.dart';

class DoubleTapColorScreen extends StatefulWidget {
  const DoubleTapColorScreen({super.key});

  @override
  State<DoubleTapColorScreen> createState() => _DoubleTapColorScreenState();
}

class _DoubleTapColorScreenState extends State<DoubleTapColorScreen> {
  Color _color = Colors.blue;

  void _toggleColor() {
    setState(() {
      _color = _color == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Double Tap'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GestureDetector(
          onDoubleTap: _toggleColor,
          child: Container(
            width: 200,
            height: 200,
            color: _color,
            child: const Center(
              child: Text(
                'Double tap me!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
