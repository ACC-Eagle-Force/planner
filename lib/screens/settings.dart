import 'package:flutter/material.dart';
import 'package:planner/services/user_session_manager.dart';

class SettingsScreen extends StatefulWidget {
  final bool isTab;
  const SettingsScreen({super.key, this.isTab = true});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _showNotifications = false;
  bool _dailyMorningSummary = true;
  bool _oneHourBeforeDeadline = true;
  bool _overdueTasksAlert = true;
  bool _showPreview = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final sessionManager = await UserSessionManager.getInstance();
      final preferences = await sessionManager.getUserPreferences();

      if (preferences != null) {
        setState(() {
          _showNotifications = preferences.pushNotificationsEnabled;
          _dailyMorningSummary = preferences.pushNotificationsEnabled;
          _oneHourBeforeDeadline = preferences.pushNotificationsEnabled;
          _overdueTasksAlert = preferences.pushNotificationsEnabled;
          _showPreview = preferences.pushNotificationsEnabled;
        });
      }
    } catch (e) {
      // Handle error silently
    }
  }

  Future<void> _saveSettings() async {
    try {
      final sessionManager = await UserSessionManager.getInstance();
      final currentPreferences = await sessionManager.getUserPreferences();

      final updatedPreferences = (currentPreferences ?? UserPreferences())
          .copyWith(pushNotificationsEnabled: _showNotifications);

      await sessionManager.saveUserPreferences(updatedPreferences);
    } catch (e) {
      // Handle error silently
    }
  }

  Future<void> _resetAllSettings() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Settings'),
        content: const Text(
          'Are you sure you want to reset all settings to their default values? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _showNotifications = false;
        _dailyMorningSummary = true;
        _oneHourBeforeDeadline = true;
        _overdueTasksAlert = true;
        _showPreview = false;
      });

      await _saveSettings();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Settings have been reset to defaults'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: widget.isTab
            ? null
            : IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
              ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subtitle
              const Text(
                'Manage your alerts',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 24),

              // Message Notifications Section
              _buildSectionHeader('MESSAGE NOTIFICATIONS'),
              const SizedBox(height: 12),
              _buildNotificationCard(),

              const SizedBox(height: 24),

              // Reminders Section
              _buildSectionHeader('REMINDERS'),
              const SizedBox(height: 12),
              _buildRemindersCard(),

              const SizedBox(height: 16),

              // Show Preview Section
              _buildShowPreviewCard(),

              const SizedBox(height: 40),

              // Reset All Settings
              Center(
                child: TextButton(
                  onPressed: _resetAllSettings,
                  child: const Text(
                    'Reset All Settings',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              // Padding for floating nav bar
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.grey.shade700,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildNotificationCard() {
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
      child: Column(
        children: [
          _buildNotificationItem(
            icon: Icons.notifications_outlined,
            title: 'Show Notifications',
            subtitle: 'Enable all alerts',
            value: _showNotifications,
            onChanged: (value) {
              setState(() {
                _showNotifications = value;
              });
              _saveSettings();
            },
          ),
          const Divider(height: 1, color: Colors.grey),
          _buildNavigationItem(
            icon: Icons.music_note_outlined,
            title: 'Sound',
            subtitle: 'Default',
            onTap: () {
              // TODO: Navigate to sound settings
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRemindersCard() {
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
      child: Column(
        children: [
          _buildNotificationItem(
            icon: Icons.schedule_outlined,
            title: 'Daily Morning Summary',
            subtitle: 'Get your day overview at 8:00 AM',
            value: _dailyMorningSummary,
            onChanged: (value) {
              setState(() {
                _dailyMorningSummary = value;
              });
            },
          ),
          const Divider(height: 1, color: Colors.grey),
          _buildNotificationItem(
            icon: Icons.notifications_outlined,
            title: '1-Hour Before Deadline',
            subtitle: 'Get reminded before tasks are due',
            value: _oneHourBeforeDeadline,
            onChanged: (value) {
              setState(() {
                _oneHourBeforeDeadline = value;
              });
            },
          ),
          const Divider(height: 1, color: Colors.grey),
          _buildNotificationItem(
            icon: Icons.warning_outlined,
            title: 'Overdue Tasks Alert',
            subtitle: 'Daily reminder for overdue tasks',
            value: _overdueTasksAlert,
            onChanged: (value) {
              setState(() {
                _overdueTasksAlert = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildShowPreviewCard() {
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
      child: _buildNotificationItem(
        icon: Icons.preview_outlined,
        title: 'Show Preview',
        subtitle: 'Display message text in notifications',
        value: _showPreview,
        onChanged: (value) {
          setState(() {
            _showPreview = value;
          });
        },
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF4682B4).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF4682B4), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF4682B4),
            activeTrackColor: const Color(0xFF4682B4).withOpacity(0.3),
            inactiveThumbColor: Colors.grey.shade400,
            inactiveTrackColor: Colors.grey.shade200,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF4682B4).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF4682B4), size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
