import 'package:flutter/material.dart';
import 'package:planner/screens/settings.dart';
import 'package:planner/screens/stats.dart';
import 'package:planner/screens/task_details.dart';
import 'package:planner/screens/transition_demo.dart';
import 'package:planner/utils/custom_routes.dart';
import 'package:planner/widgets/bottom_navigation_bar_widget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedCategory = 0;
  final List<String> _categories = ['All', 'Academic', 'Club', 'Personal'];
  final List<int> _categoryCounts = [5, 2, 2, 1];

  final List<TaskData> _tasks = [
    TaskData(
      title: 'Complete Machine Learning assignment on neural networks',
      category: 'Academic',
      dueDate: 'Oct 5',
      categoryColor: const Color(0xFF9C27B0), // Purple
      priority: 'High',
      description:
          'Complete the neural networks assignment covering backpropagation, gradient descent, and deep learning concepts. Include implementation of a multi-layer perceptron.',
    ),
    TaskData(
      title: 'Prepare presentation deck for club meeting',
      category: 'Club',
      dueDate: 'Oct 4',
      categoryColor: const Color(0xFF4682B4), // Blue
      priority: 'Medium',
      description:
          'Create a comprehensive presentation for the upcoming club meeting covering quarterly activities, upcoming events, and member recruitment strategies.',
    ),
    TaskData(
      title: 'Schedule dentist appointment',
      category: 'Personal',
      dueDate: 'Oct 3',
      categoryColor: const Color(0xFF4CAF50), // Green
      priority: 'Low',
      description:
          'Call the dental office to schedule a routine checkup and cleaning appointment. Check availability for next week.',
    ),
    TaskData(
      title: 'Submit hackathon project proposal',
      category: 'Club',
      dueDate: 'Oct 6',
      categoryColor: const Color(0xFF4682B4), // Blue
      priority: 'High',
      description:
          'Finalize and submit the hackathon project proposal including team details, project description, and technical requirements.',
    ),
  ];

  late BottomNavigationController _navigationController;

  @override
  void initState() {
    super.initState();
    _navigationController = BottomNavigationController(
      items: AppNavigationItems.defaultItems,
      initialIndex: 0,
    );

    // Listen to navigation changes
    _navigationController.addListener(_onNavigationChanged);
  }

  @override
  void dispose() {
    _navigationController.removeListener(_onNavigationChanged);
    _navigationController.dispose();
    super.dispose();
  }

  void _onNavigationChanged() {
    final selectedItem = _navigationController.selectedItem;

    // Navigate based on selected tab
    switch (selectedItem.route) {
      case '/tasks':
        // TODO: Navigate to tasks screen
        break;
      case '/stats':
        AppNavigator.push(
          context,
          const StatsScreen(),
          transitionType: TransitionType.slide,
        );
        // Reset to home tab after navigation
        Future.delayed(const Duration(milliseconds: 100), () {
          _navigationController.setSelectedIndex(0);
        });
        break;
      case '/settings':
        AppNavigator.push(
          context,
          const SettingsScreen(),
          transitionType: TransitionType.slide,
        );
        // Reset to home tab after navigation
        Future.delayed(const Duration(milliseconds: 100), () {
          _navigationController.setSelectedIndex(0);
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Greeting and Date
            _buildGreeting(),

            const SizedBox(height: 24),

            // Category Filters
            _buildCategoryFilters(),

            const SizedBox(height: 24),

            // Active Tasks Section
            _buildActiveTasksSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new task functionality
        },
        backgroundColor: const Color(0xFF4682B4), // Blue
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: ManagedBottomNavigationBar(
        controller: _navigationController,
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // App Icon and Name
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4500), // Orange-red
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(Icons.star, color: Colors.white, size: 20),
                    ),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: Color(0xFF32CD32), // Green
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Wanex',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          // Search and Profile
          Row(
            children: [
              IconButton(
                onPressed: () {
                  AppNavigator.push(
                    context,
                    const TransitionDemoScreen(),
                    transitionType: TransitionType.slideFade,
                  );
                },
                icon: const Icon(Icons.animation, color: Colors.grey),
              ),
              const SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFF4682B4), // Blue
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGreeting() {
    final now = DateTime.now();
    final hour = now.hour;

    String greeting;
    String emoji;

    if (hour < 12) {
      greeting = 'Good morning!';
      emoji = '🌅';
    } else if (hour < 17) {
      greeting = 'Good afternoon!';
      emoji = '☀️';
    } else {
      greeting = 'Good evening!';
      emoji = '🌙';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$greeting $emoji',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text(
                _getFormattedDate(now),
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getFormattedDate(DateTime date) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];
    final day = date.day;

    return '$weekday, $month $day';
  }

  Widget _buildCategoryFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_categories.length, (index) {
            final isSelected = _selectedCategory == index;
            return Container(
              margin: EdgeInsets.only(
                right: index < _categories.length - 1 ? 12 : 0,
              ),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _selectedCategory = index;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSelected
                      ? const Color(0xFF4682B4) // Blue
                      : Colors.white,
                  foregroundColor: isSelected
                      ? Colors.white
                      : Colors.grey.shade600,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF4682B4)
                          : Colors.grey.shade300,
                    ),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  '${_categories[index]} ${_categoryCounts[index]}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildActiveTasksSection() {
    final filteredTasks = _selectedCategory == 0
        ? _tasks
        : _tasks
              .where((task) => task.category == _categories[_selectedCategory])
              .toList();

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'ACTIVE TASKS',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  '${filteredTasks.length}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredTasks.length,
                itemBuilder: (context, index) {
                  final task = filteredTasks[index];
                  return _buildTaskCard(task);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(TaskData task) {
    return GestureDetector(
      onTap: () async {
        // Navigate to task details screen
        final updatedTask = await Navigator.of(context).push<TaskData>(
          MaterialPageRoute(
            builder: (context) => TaskDetailsScreen(task: task),
          ),
        );

        // Update the task if it was modified
        if (updatedTask != null) {
          setState(() {
            final index = _tasks.indexWhere((t) => t.title == task.title);
            if (index != -1) {
              _tasks[index] = updatedTask;
            }
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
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
        child: Row(
          children: [
            // Checkbox
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.isCompleted
                    ? task.categoryColor
                    : Colors.transparent,
                border: Border.all(color: task.categoryColor, width: 2),
              ),
              child: task.isCompleted
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),

            // Task content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: task.isCompleted ? Colors.grey : Colors.black87,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      decorationColor: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: task.categoryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          task.category,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: task.categoryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.schedule,
                        size: 14,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task.dueDate,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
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

class TaskData {
  final String title;
  final String category;
  final String dueDate;
  final Color categoryColor;
  final String priority;
  final String description;
  final bool isCompleted;

  TaskData({
    required this.title,
    required this.category,
    required this.dueDate,
    required this.categoryColor,
    this.priority = 'Medium',
    this.description = '',
    this.isCompleted = false,
  });

  TaskData copyWith({
    String? title,
    String? category,
    String? dueDate,
    Color? categoryColor,
    String? priority,
    String? description,
    bool? isCompleted,
  }) {
    return TaskData(
      title: title ?? this.title,
      category: category ?? this.category,
      dueDate: dueDate ?? this.dueDate,
      categoryColor: categoryColor ?? this.categoryColor,
      priority: priority ?? this.priority,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
