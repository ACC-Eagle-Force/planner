import 'package:flutter/material.dart';
import 'package:planner/utils/custom_routes.dart';

class TransitionDemoScreen extends StatelessWidget {
  const TransitionDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Transition Demo'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Custom Route Transitions',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap any button to see different transition animations',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 30),

            Expanded(
              child: ListView(
                children: [
                  _buildTransitionButton(
                    context,
                    'Slide Transition',
                    'Slide from right to left',
                    TransitionType.slide,
                    const Color(0xFF4682B4),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Slide Left Transition',
                    'Slide from left to right',
                    TransitionType.slideLeft,
                    const Color(0xFF9C27B0),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Slide Up Transition',
                    'Slide from bottom to top',
                    TransitionType.slideUp,
                    const Color(0xFF4CAF50),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Fade Transition',
                    'Fade in/out effect',
                    TransitionType.fade,
                    const Color(0xFFFF9800),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Scale Transition',
                    'Scale in/out effect',
                    TransitionType.scale,
                    const Color(0xFFE91E63),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Rotation Transition',
                    'Rotate in/out effect',
                    TransitionType.rotation,
                    const Color(0xFF795548),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Slide + Fade Transition',
                    'Combined slide and fade',
                    TransitionType.slideFade,
                    const Color(0xFF607D8B),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Elastic Transition',
                    'Elastic bounce effect',
                    TransitionType.elastic,
                    const Color(0xFF3F51B5),
                  ),
                  const SizedBox(height: 12),

                  _buildTransitionButton(
                    context,
                    'Bounce Transition',
                    'Bounce effect',
                    TransitionType.bounce,
                    const Color(0xFF009688),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransitionButton(
    BuildContext context,
    String title,
    String subtitle,
    TransitionType transitionType,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: () {
          AppNavigator.push(
            context,
            _buildDemoScreen(title, color),
            transitionType: transitionType,
          );
        },
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.play_arrow, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }

  Widget _buildDemoScreen(String title, Color color) {
    return _DemoScreen(title: title, color: color);
  }
}

class _DemoScreen extends StatelessWidget {
  final String title;
  final Color color;

  const _DemoScreen({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color.withOpacity(0.1),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: const Icon(Icons.check, color: Colors.white, size: 60),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'This screen demonstrates the $title animation',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
