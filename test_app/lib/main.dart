import 'package:flutter/material.dart';
import 'package:flutter_scroll_animation/flutter_scroll_animation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Scroll Animate List')),
        body: ScrollAnimateList(

          itemCount: 30,
          animation: ScrollAnimation.slideDown,
          interval: const Duration(milliseconds: 1),
          
          // visibilityThreshold: 0.2,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Animated Item ${index + 1}'),
                subtitle: const Text('Powered by flutter_scroll_animate'),
              ),
            );
          },
        ),
      ),
    );
  }
}
