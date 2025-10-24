# Stats Screen Documentation

This document explains the Stats screen implementation in the Wanex app, which provides comprehensive analytics and productivity insights.

## Overview

The Stats screen displays "Life Balance" analytics with task distribution charts, productivity insights, and performance metrics. It helps users track their productivity across different categories and time periods.

## Files Structure

```
lib/
├── screens/
│   ├── stats.dart                       # Main stats screen
│   └── home/
│       └── home.dart                    # Updated with stats navigation
```

## Screen Layout

### Header Section

- **Back Button**: iOS-style arrow for navigation
- **Title**: "Life Balance" in large, bold text
- **Subtitle**: "Track your productivity." description
- **Period Selector**: Blue pill-shaped dropdown with "This week" and chevron

### Task Distribution Section

- **Section Title**: "Task Distribution" heading
- **Donut Chart**: Custom-painted chart showing task distribution
- **Total Tasks**: "27" prominently displayed in chart center
- **Category Cards**: Three horizontal cards showing Academic, Club, Personal

### Insights Section

- **Section Title**: "Insights" heading
- **Completion Rate Card**: 86% completion rate with target icon
- **Most Active Card**: Academic category with trending icon
- **Longest Streak Card**: 7 days streak with trophy icon

## Key Features

### 1. Time Period Selection

```dart
final List<String> _periods = [
  'This week', 
  'This month', 
  'This year', 
  'All time'
];
```

### 2. Task Distribution Visualization

- **Donut Chart**: Custom-painted chart with three segments
- **Purple Segment**: Academic tasks (45%)
- **Blue Segment**: Club tasks (45%)
- **Green Segment**: Personal tasks (10%)
- **Center Display**: Total task count (27)

### 3. Category Cards

- **Academic Card**: Purple theme, 45%, 12 tasks
- **Club Card**: Blue theme, 45%, 12 tasks
- **Personal Card**: Green theme, 10%, 3 tasks

### 4. Productivity Insights

- **Completion Rate**: 86% with encouraging message
- **Most Active**: Academic category with task count
- **Longest Streak**: 7 days with motivational text

## Custom Components

### DonutChartPainter

```dart
class DonutChartPainter extends CustomPainter {
  final List<TaskCategoryData> data;
  
  @override
  void paint(Canvas canvas, Size size) {
    // Custom painting logic for donut chart
  }
}
```

### Data Models

```dart
class TaskCategoryData {
  final String name;
  final int count;
  final int percentage;
  final Color color;
}

class InsightData {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
}
```

## Visual Design

### Color Scheme

- **Academic**: Purple (#9C27B0)
- **Club**: Blue (#4682B4)
- **Personal**: Green (#4CAF50)
- **Background**: White with subtle shadows
- **Text**: Black87 for titles, grey for subtitles

### Typography

- **Main Title**: 24px, bold, black87
- **Subtitle**: 14px, normal, grey
- **Section Headers**: 20px, bold, black87
- **Chart Center**: 32px, bold for total count
- **Card Values**: 24px, bold, category color

### Layout Structure

- **Header**: AppBar with custom styling
- **Body**: SingleChildScrollView with padding
- **Cards**: Rounded corners with subtle shadows
- **Spacing**: Consistent 16-32px margins

## Interactive Elements

### Period Dropdown

- **Blue Pill Design**: Matches app theme
- **Dropdown Options**: This week, month, year, all time
- **State Management**: Updates selected period
- **Visual Feedback**: White text on blue background

### Navigation Integration

- **Bottom Navigation**: Stats tab integration
- **Header Access**: Analytics icon in home header
- **Custom Transitions**: Slide animation for smooth UX

## Data Management

### Sample Data Structure

```dart
final Map<String, TaskCategoryData> _taskData = {
  'Academic': TaskCategoryData(
    name: 'Academic',
    count: 12,
    percentage: 45,
    color: Color(0xFF9C27B0),
  ),
  // ... other categories
};
```

### Insights Data

```dart
final Map<String, InsightData> _insights = {
  'completion': InsightData(
    title: 'Completion Rate',
    value: '86%',
    subtitle: 'Great progress!',
    icon: Icons.track_changes,
    color: Color(0xFF4682B4),
  ),
  // ... other insights
};
```

## Chart Implementation

### Custom Painting

- **Canvas Drawing**: Custom painter for donut chart
- **Arc Segments**: Proportional to task percentages
- **Inner Circle**: White circle for donut effect
- **Color Coding**: Each segment uses category color

### Mathematical Calculations

```dart
final sweepAngle = (category.percentage / 100) * 2 * math.pi;
```

## User Experience Features

### Visual Hierarchy

- **Clear Sections**: Distinct task distribution and insights
- **Prominent Numbers**: Large, bold values for key metrics
- **Color Coding**: Consistent colors across all elements
- **Card Design**: Clean, modern card layouts

### Responsive Design

- **Scrollable Content**: Handles different screen sizes
- **Flexible Layout**: Adapts to content changes
- **Touch Targets**: Proper sizing for mobile interaction

## Navigation Integration

### From Home Screen

- **Stats Icon**: Direct access from header
- **Bottom Navigation**: Stats tab integration
- **Custom Transitions**: Slide animation for smooth UX

### Bottom Navigation Integration

```dart
case '/stats':
  AppNavigator.push(context, const StatsScreen());
  break;
```

## Future Enhancements

### Planned Features

1. **Real Data Integration**: Connect to actual task data
2. **Interactive Charts**: Tap segments for details
3. **Time Period Filtering**: Dynamic data based on selection
4. **Export Functionality**: Share insights and reports
5. **Goal Setting**: Set and track productivity goals

### Advanced Analytics

1. **Trend Analysis**: Historical performance trends
2. **Predictive Insights**: AI-powered recommendations
3. **Comparative Analysis**: Week-over-week comparisons
4. **Productivity Patterns**: Time-based activity analysis
5. **Achievement Badges**: Gamification elements

## Performance Considerations

### Optimization

- **Custom Painting**: Efficient canvas drawing
- **State Management**: Minimal rebuilds with setState
- **Memory Usage**: Proper disposal of resources
- **Rendering**: Optimized chart rendering

### Best Practices

- **Data Validation**: Ensure valid percentages and counts
- **Error Handling**: Graceful fallbacks for data issues
- **Loading States**: Show loading indicators for data fetching
- **Caching**: Cache chart calculations for performance

## Testing

### Manual Testing

1. **Chart Rendering**: Verify donut chart displays correctly
2. **Period Selection**: Test dropdown functionality
3. **Navigation**: Test all navigation paths
4. **Responsive Design**: Test on different screen sizes
5. **Data Updates**: Verify chart updates with data changes

### Automated Testing

```dart
// Example test for stats screen
testWidgets('Stats screen displays correctly', (tester) async {
  await tester.pumpWidget(const MaterialApp(home: StatsScreen()));
  
  // Verify main elements are present
  expect(find.text('Life Balance'), findsOneWidget);
  expect(find.text('Task Distribution'), findsOneWidget);
  expect(find.text('Insights'), findsOneWidget);
  
  // Verify chart is rendered
  expect(find.byType(CustomPaint), findsOneWidget);
});
```

## Accessibility Features

### Visual Accessibility

- **High Contrast**: Clear color differentiation
- **Large Text**: Readable font sizes
- **Clear Hierarchy**: Proper information structure
- **Color Independence**: Information not solely color-dependent

### Interaction Accessibility

- **Touch Targets**: Proper sizing for mobile
- **Screen Reader Support**: Semantic labels
- **Keyboard Navigation**: Tab order support
- **Focus Management**: Clear focus indicators

## Troubleshooting

### Common Issues

1. **Chart Not Rendering**: Check CustomPainter implementation
2. **Data Not Updating**: Verify state management
3. **Navigation Issues**: Check route configuration
4. **Performance Issues**: Optimize chart rendering

### Debug Tips

1. Use `debugPrint` for data values
2. Check chart calculations manually
3. Test with different data sets
4. Verify color values and percentages

The Stats screen provides a comprehensive analytics dashboard that helps users understand their productivity patterns and track their progress across different task categories and time periods.
