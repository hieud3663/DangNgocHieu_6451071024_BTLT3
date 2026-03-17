import 'package:flutter/material.dart';

class SwipeImageScreen extends StatefulWidget {
  const SwipeImageScreen({super.key});

  @override
  State<SwipeImageScreen> createState() => _SwipeImageScreenState();
}

class _SwipeImageScreenState extends State<SwipeImageScreen> {
  static const List<String> _images = [
    'assets/images/sony_headphone.jpg',
    'assets/images/nike_shoes.jpg',
    'assets/images/uniqlo_jacket.jpg',
  ];

  static const List<String> _labels = [
    'Tai nghe Sony',
    'Giày Nike',
    'Áo khoác Uniqlo',
  ];

  int _index = 0;

  void _next() {
    if (_index < _images.length - 1) setState(() => _index++);
  }

  void _prev() {
    if (_index > 0) setState(() => _index--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Swipe hình'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity == null) return;
          if (details.primaryVelocity! < -200) _next();
          if (details.primaryVelocity! > 200) _prev();
        },
        child: Column(
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Image.asset(
                  _images[_index],
                  key: ValueKey(_index),
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  Text(
                    _labels[_index],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_images.length, (i) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _index == i ? 16 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _index == i ? Colors.teal : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_index + 1} / ${_images.length}  •  Swipe để chuyển',
                    style: TextStyle(color: Colors.grey.shade600),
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
