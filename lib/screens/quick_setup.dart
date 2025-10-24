import 'package:flutter/material.dart';
import 'package:planner/screens/home/home.dart';
import 'package:planner/services/user_session_manager.dart';
import 'package:planner/utils/custom_routes.dart';

class QuickSetupScreen extends StatefulWidget {
  const QuickSetupScreen({super.key});

  @override
  State<QuickSetupScreen> createState() => _QuickSetupScreenState();
}

class _QuickSetupScreenState extends State<QuickSetupScreen> {
  bool _pushNotificationsEnabled = true;
  bool _clipboardAccessEnabled = true;
  bool _cloudSyncEnabled = true;

  void _navigateToHome() async {
    // Save user preferences and mark setup as completed
    try {
      final sessionManager = await UserSessionManager.getInstance();

      // Save user preferences
      final preferences = UserPreferences(
        pushNotificationsEnabled: _pushNotificationsEnabled,
        clipboardAccessEnabled: _clipboardAccessEnabled,
        cloudSyncEnabled: _cloudSyncEnabled,
      );
      await sessionManager.saveUserPreferences(preferences);

      // Mark quick setup as completed
      await sessionManager.setQuickSetupCompleted();

      // Mark first time as completed
      await sessionManager.setFirstTimeCompleted();

      // Create default user data
      final userData = UserData(
        name: 'User',
        email: 'user@wanex.com',
        createdAt: DateTime.now(),
        lastUpdated: DateTime.now(),
      );
      await sessionManager.saveUserData(userData);
    } catch (e) {
      // Handle error silently
    }

    AppNavigator.pushReplacement(
      context,
      const MyHomePage(title: 'Wanex Home'),
      transitionType: TransitionType.elastic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Progress indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildProgressDot(true),
                  const SizedBox(width: 8),
                  _buildProgressDot(true),
                  const SizedBox(width: 8),
                  _buildProgressDot(false),
                ],
              ),

              const SizedBox(height: 40),

              // Title
              const Text(
                'Quick Setup',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              // Subtitle
              Text(
                'Enable features to get the most out of Wanex',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Feature cards
              Expanded(
                child: Column(
                  children: [
                    // Push Notifications Card
                    _buildFeatureCard(
                      icon: Icons.notifications_outlined,
                      title: 'Push Notifications',
                      subtitle: 'Get timely reminders for your tasks',
                      isEnabled: _pushNotificationsEnabled,
                      onToggle: (value) {
                        setState(() {
                          _pushNotificationsEnabled = value;
                        });
                      },
                      accentColor: const Color(0xFF4682B4), // Blue
                    ),

                    const SizedBox(height: 16),

                    // Clipboard Access Card
                    _buildFeatureCard(
                      icon: Icons.content_copy_outlined,
                      title: 'Clipboard Access',
                      subtitle: 'Capture tasks instantly',
                      isEnabled: _clipboardAccessEnabled,
                      onToggle: (value) {
                        setState(() {
                          _clipboardAccessEnabled = value;
                        });
                      },
                      accentColor: const Color(0xFF9C27B0), // Purple
                    ),

                    const SizedBox(height: 16),

                    // Cloud Sync Card
                    _buildFeatureCard(
                      icon: Icons.cloud_outlined,
                      title: 'Cloud Sync',
                      subtitle: 'Keep tasks synced across devices',
                      isEnabled: _cloudSyncEnabled,
                      onToggle: (value) {
                        setState(() {
                          _cloudSyncEnabled = value;
                        });
                      },
                      accentColor: const Color(0xFF4CAF50), // Green
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _navigateToHome,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4682B4), // Blue
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Skip button
              TextButton(
                onPressed: _navigateToHome,
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive
            ? const Color(0xFF4682B4) // Blue
            : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isEnabled,
    required ValueChanged<bool> onToggle,
    required Color accentColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withOpacity(0.3), width: 1),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: accentColor, size: 20),
          ),

          const SizedBox(width: 16),

          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Toggle switch
          Switch(
            value: isEnabled,
            onChanged: onToggle,
            activeColor: accentColor,
            activeTrackColor: accentColor.withOpacity(0.3),
            inactiveThumbColor: Colors.grey.shade400,
            inactiveTrackColor: Colors.grey.shade200,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}
