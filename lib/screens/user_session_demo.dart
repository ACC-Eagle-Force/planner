import 'package:flutter/material.dart';
import 'package:planner/services/user_session_manager.dart';

class UserSessionDemoScreen extends StatefulWidget {
  const UserSessionDemoScreen({super.key});

  @override
  State<UserSessionDemoScreen> createState() => _UserSessionDemoScreenState();
}

class _UserSessionDemoScreenState extends State<UserSessionDemoScreen> {
  UserSessionSummary? _sessionSummary;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSessionData();
  }

  Future<void> _loadSessionData() async {
    try {
      final sessionManager = await UserSessionManager.getInstance();
      final summary = await sessionManager.getSessionSummary();
      setState(() {
        _sessionSummary = summary;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _resetApp() async {
    try {
      final sessionManager = await UserSessionManager.getInstance();
      await sessionManager.resetApp();
      await _loadSessionData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('App data reset successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error resetting app: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _clearUserData() async {
    try {
      final sessionManager = await UserSessionManager.getInstance();
      await sessionManager.clearUserData();
      await _loadSessionData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('User data cleared successfully!'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error clearing user data: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Session Demo'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _loadSessionData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _sessionSummary == null
          ? const Center(child: Text('Failed to load session data'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Session Status Card
                  _buildSessionStatusCard(),
                  const SizedBox(height: 16),

                  // User Data Card
                  _buildUserDataCard(),
                  const SizedBox(height: 16),

                  // Preferences Card
                  _buildPreferencesCard(),
                  const SizedBox(height: 16),

                  // Login Info Card
                  _buildLoginInfoCard(),
                  const SizedBox(height: 16),

                  // Action Buttons
                  _buildActionButtons(),
                ],
              ),
            ),
    );
  }

  Widget _buildSessionStatusCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Session Status',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildStatusRow(
              'First Time User',
              _sessionSummary!.isFirstTime,
              _sessionSummary!.isFirstTime ? Colors.red : Colors.green,
            ),
            _buildStatusRow(
              'Onboarding Completed',
              _sessionSummary!.onboardingCompleted,
              _sessionSummary!.onboardingCompleted ? Colors.green : Colors.red,
            ),
            _buildStatusRow(
              'Quick Setup Completed',
              _sessionSummary!.quickSetupCompleted,
              _sessionSummary!.quickSetupCompleted ? Colors.green : Colors.red,
            ),
            _buildStatusRow(
              'Initial Setup Complete',
              _sessionSummary!.hasCompletedInitialSetup,
              _sessionSummary!.hasCompletedInitialSetup
                  ? Colors.green
                  : Colors.red,
            ),
            _buildStatusRow(
              'Returning User',
              _sessionSummary!.isReturningUser,
              _sessionSummary!.isReturningUser ? Colors.blue : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserDataCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'User Data',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (_sessionSummary!.userData != null) ...[
              _buildInfoRow(
                'Name',
                _sessionSummary!.userData!.name ?? 'Not set',
              ),
              _buildInfoRow(
                'Email',
                _sessionSummary!.userData!.email ?? 'Not set',
              ),
              _buildInfoRow(
                'Avatar',
                _sessionSummary!.userData!.avatar ?? 'Not set',
              ),
              _buildInfoRow(
                'Created At',
                _sessionSummary!.userData!.createdAt?.toString() ?? 'Not set',
              ),
              _buildInfoRow(
                'Last Updated',
                _sessionSummary!.userData!.lastUpdated?.toString() ?? 'Not set',
              ),
            ] else
              const Text('No user data available'),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferencesCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'User Preferences',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (_sessionSummary!.preferences != null) ...[
              _buildStatusRow(
                'Push Notifications',
                _sessionSummary!.preferences!.pushNotificationsEnabled,
                _sessionSummary!.preferences!.pushNotificationsEnabled
                    ? Colors.green
                    : Colors.red,
              ),
              _buildStatusRow(
                'Clipboard Access',
                _sessionSummary!.preferences!.clipboardAccessEnabled,
                _sessionSummary!.preferences!.clipboardAccessEnabled
                    ? Colors.green
                    : Colors.red,
              ),
              _buildStatusRow(
                'Cloud Sync',
                _sessionSummary!.preferences!.cloudSyncEnabled,
                _sessionSummary!.preferences!.cloudSyncEnabled
                    ? Colors.green
                    : Colors.red,
              ),
              _buildInfoRow(
                'Theme Mode',
                _sessionSummary!.preferences!.themeMode,
              ),
              _buildInfoRow('Language', _sessionSummary!.preferences!.language),
              _buildStatusRow(
                'Dark Mode',
                _sessionSummary!.preferences!.darkModeEnabled,
                _sessionSummary!.preferences!.darkModeEnabled
                    ? Colors.blue
                    : Colors.grey,
              ),
            ] else
              const Text('No preferences set'),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Login Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              'Login Count',
              _sessionSummary!.loginCount.toString(),
            ),
            _buildInfoRow(
              'Last Login',
              _sessionSummary!.lastLoginDate?.toString() ?? 'Never',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _clearUserData,
                    icon: const Icon(Icons.person_remove),
                    label: const Text('Clear User Data'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _resetApp,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset App'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, bool status, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color),
            ),
            child: Text(
              status ? 'Yes' : 'No',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value, style: TextStyle(color: Colors.grey.shade600)),
          ),
        ],
      ),
    );
  }
}
