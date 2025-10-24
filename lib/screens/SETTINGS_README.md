# Settings Screen Documentation

This document explains the Settings screen implementation in the Wanex app, which provides comprehensive notification and reminder management.

## Overview

The Settings screen allows users to manage their notification preferences, set up reminders, and configure various alert settings. It integrates with the UserSessionManager to persist user preferences across app sessions.

## Files Structure

```
lib/
├── screens/
│   ├── settings.dart                    # Main settings screen
│   └── home/
│       └── home.dart                    # Updated with settings navigation
└── services/
    └── user_session_manager.dart        # Handles preference persistence
```

## Screen Layout

### Header Section

- **Back Button**: iOS-style arrow for navigation
- **Title**: "Settings" in bold text
- **Subtitle**: "Manage your alerts" description

### Message Notifications Section

- **Show Notifications**: Master toggle for all notifications
- **Sound**: Navigation item to sound settings (with arrow)

### Reminders Section

- **Daily Morning Summary**: 8:00 AM day overview reminder
- **1-Hour Before Deadline**: Task deadline warnings
- **Overdue Tasks Alert**: Daily overdue task reminders

### Show Preview Section

- **Show Preview**: Toggle for message text in notifications

### Reset Section

- **Reset All Settings**: Red text button for resetting to defaults

## Key Features

### 1. Notification Management

```dart
// Toggle notifications on/off
bool _showNotifications = false;

// Save to SharedPreferences
await sessionManager.saveUserPreferences(updatedPreferences);
```

### 2. Reminder Settings

- **Daily Morning Summary**: Enabled by default
- **Deadline Reminders**: 1-hour advance warning
- **Overdue Alerts**: Daily notifications for overdue tasks

### 3. Preview Settings

- **Show Preview**: Controls message text visibility in notifications
- **Privacy Control**: Users can hide sensitive content

### 4. Reset Functionality

- **Confirmation Dialog**: Prevents accidental resets
- **Default Values**: Restores original settings
- **Success Feedback**: Shows confirmation message

## User Experience Features

### Visual Design

- **Clean Layout**: Card-based design with subtle shadows
- **Consistent Icons**: Blue-themed icons for all settings
- **Toggle Switches**: Material Design switches with custom colors
- **Section Headers**: Clear categorization with uppercase labels

### Interaction Patterns

- **Immediate Feedback**: Settings save automatically
- **Visual States**: Clear on/off states for toggles
- **Navigation**: Smooth transitions with custom routes
- **Error Handling**: Graceful fallbacks for save failures

## Data Persistence

### UserSessionManager Integration

```dart
// Load existing preferences
final preferences = await sessionManager.getUserPreferences();

// Save updated preferences
await sessionManager.saveUserPreferences(updatedPreferences);
```

### Preference Model

```dart
class UserPreferences {
  final bool pushNotificationsEnabled;
  final bool clipboardAccessEnabled;
  final bool cloudSyncEnabled;
  final String themeMode;
  final String language;
  final bool darkModeEnabled;
}
```

## Navigation Integration

### From Home Screen

- **Settings Icon**: Direct access from header
- **Bottom Navigation**: Settings tab integration
- **Custom Transitions**: Slide animation for smooth UX

### Bottom Navigation Integration

```dart
// Listen to navigation changes
_navigationController.addListener(_onNavigationChanged);

// Handle settings tab tap
case '/settings':
  AppNavigator.push(context, const SettingsScreen());
  break;
```

## Settings Categories

### Message Notifications

- **Master Control**: Single toggle for all notifications
- **Sound Settings**: Navigation to audio preferences
- **Visual Feedback**: Clear enabled/disabled states

### Reminders

- **Daily Summary**: Morning overview at 8:00 AM
- **Deadline Warnings**: 1-hour advance notifications
- **Overdue Alerts**: Daily reminders for late tasks

### Preview Settings

- **Message Content**: Show/hide notification text
- **Privacy Control**: Protect sensitive information
- **User Choice**: Individual preference setting

## Reset Functionality

### Confirmation Process

1. **User Taps Reset**: Shows confirmation dialog
2. **Confirmation Required**: Prevents accidental resets
3. **Default Restoration**: Resets all settings to defaults
4. **Success Feedback**: Shows confirmation message

### Reset Values

```dart
// Default settings after reset
_showNotifications = false;
_dailyMorningSummary = true;
_oneHourBeforeDeadline = true;
_overdueTasksAlert = true;
_showPreview = false;
```

## Accessibility Features

### Visual Accessibility

- **High Contrast**: Clear color differentiation
- **Large Touch Targets**: Easy-to-tap buttons and toggles
- **Clear Typography**: Readable fonts and sizes
- **Visual Hierarchy**: Clear information structure

### Interaction Accessibility

- **Screen Reader Support**: Proper semantic labels
- **Keyboard Navigation**: Tab order support
- **Focus Management**: Clear focus indicators
- **Error Communication**: Accessible error messages

## Future Enhancements

### Planned Features

1. **Sound Customization**: Individual sound settings
2. **Time Customization**: Custom reminder times
3. **Frequency Settings**: Reminder frequency options
4. **Category Filters**: Notification filtering by type
5. **Snooze Options**: Temporary notification delays

### Advanced Settings

1. **Do Not Disturb**: Scheduled quiet hours
2. **Priority Levels**: High/medium/low priority notifications
3. **Location-Based**: Location-aware reminders
4. **Smart Scheduling**: AI-powered optimal timing
5. **Integration Settings**: Third-party app connections

## Testing

### Manual Testing

1. **Toggle Functionality**: Test all switches
2. **Persistence**: Verify settings save across app restarts
3. **Reset Function**: Test reset confirmation and execution
4. **Navigation**: Test all navigation paths
5. **Error Handling**: Test with network issues

### Automated Testing

```dart
// Example test for settings persistence
testWidgets('Settings persist after app restart', (tester) async {
  // Navigate to settings
  await tester.tap(find.byIcon(Icons.settings));
  await tester.pumpAndSettle();
  
  // Toggle a setting
  await tester.tap(find.byType(Switch).first);
  await tester.pumpAndSettle();
  
  // Restart app and verify setting persisted
  // ... test implementation
});
```

## Performance Considerations

### Optimization

- **Lazy Loading**: Load preferences only when needed
- **Efficient Updates**: Only save changed preferences
- **Memory Management**: Proper disposal of controllers
- **Background Processing**: Non-blocking save operations

### Best Practices

- **Error Handling**: Graceful fallbacks for save failures
- **User Feedback**: Clear indication of save status
- **Data Validation**: Validate settings before saving
- **Backup Strategy**: Handle preference corruption

## Troubleshooting

### Common Issues

1. **Settings Not Saving**: Check SharedPreferences permissions
2. **Navigation Issues**: Verify route configuration
3. **UI Not Updating**: Check state management
4. **Reset Not Working**: Verify confirmation dialog

### Debug Tips

1. Use `debugPrint` for preference loading/saving
2. Check SharedPreferences values in device settings
3. Test with different user scenarios
4. Verify error handling paths

The Settings screen provides a comprehensive and user-friendly interface for managing all notification and reminder preferences, with robust data persistence and smooth user experience.
