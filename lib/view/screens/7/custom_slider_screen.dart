import 'package:flutter/material.dart';

class CustomSliderScreen extends StatefulWidget {
  const CustomSliderScreen({super.key});

  @override
  State<CustomSliderScreen> createState() => _CustomSliderScreenState();
}

class _CustomSliderScreenState extends State<CustomSliderScreen> {
  double _value = 0;

  static const double _trackWidth = 280;
  static const double _thumbRadius = 14;

  @override
  Widget build(BuildContext context) {
    final thumbX = (_value / 100) * _trackWidth;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Slider tự tạo'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Giá trị: ${_value.round()}',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: _trackWidth,
              height: _thumbRadius * 2 + 20,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  // Track background
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  // Track fill
                  Container(
                    width: thumbX,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  // Thumb
                  Positioned(
                    left: thumbX - _thumbRadius,
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          final newX = thumbX + details.delta.dx;
                          _value = (newX / _trackWidth * 100).clamp(0, 100);
                        });
                      },
                      child: Container(
                        width: _thumbRadius * 2,
                        height: _thumbRadius * 2,
                        decoration: const BoxDecoration(
                          color: Colors.teal,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
