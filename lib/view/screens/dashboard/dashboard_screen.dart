import 'package:flutter/material.dart';
import '../../../models/dashboard_item.dart';
import '../../../widget/dashboard_card.dart';
import '../1/tap_basic_screen.dart';
import '../2/double_tap_color_screen.dart';
import '../3/long_press_screen.dart';
import '../4/tap_counter_screen.dart';
import '../5/pointer_events_screen.dart';
import '../6/drag_circle_screen.dart';
import '../7/custom_slider_screen.dart';
import '../8/gesture_grid_screen.dart';
import '../9/swipe_image_screen.dart';
import '../10/dismiss_list_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      DashboardItem(
        icon: Icons.touch_app,
        iconColor: Colors.blue,
        label: 'Bài 1: Tap cơ bản',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TapBasicScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.colorize,
        iconColor: Colors.red,
        label: 'Bài 2: Double Tap màu',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DoubleTapColorScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.pan_tool,
        iconColor: Colors.green,
        label: 'Bài 3: Long Press',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LongPressScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.pin,
        iconColor: Colors.orange,
        label: 'Bài 4: Đếm Tap',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TapCounterScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.ads_click,
        iconColor: Colors.purple,
        label: 'Bài 5: Pointer Events',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PointerEventsScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.circle,
        iconColor: Colors.cyan,
        label: 'Bài 6: Kéo hình tròn',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DragCircleScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.tune,
        iconColor: Colors.amber,
        label: 'Bài 7: Slider tự tạo',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CustomSliderScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.grid_on,
        iconColor: Colors.indigo,
        label: 'Bài 8: Gesture Grid',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GestureGridScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.swipe,
        iconColor: Colors.pink,
        label: 'Bài 9: Swipe hình',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SwipeImageScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.delete_sweep,
        iconColor: Colors.brown,
        label: 'Bài 10: Kéo xóa item',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DismissListScreen()),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: items.map((item) => DashboardCard(item: item)).toList(),
        ),
      ),
    );
  }
}
