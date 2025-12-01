import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/calendar_provider.dart';
import '../providers/location_provider.dart';
import '../widgets/glass_card.dart';
import '../widgets/smart_stack_widget.dart';
import '../../core/themes/app_theme.dart';
import '../../core/constants/app_constants.dart';
import 'ai_assistant_page.dart';
import 'ar_compass_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late PageController _pageController;
  int _currentPage = 1; // Start with today

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _loadTodayData();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _loadTodayData() {
    final today = DateTime.now();
    final locationState = ref.read(locationStateProvider);
    final region = locationState.location?.region ?? 'kolkata';
    
    ref.read(calendarProvider.notifier).loadCalendarDay(today, region);
  }

  void _loadDateData(DateTime date) {
    final locationState = ref.read(locationStateProvider);
    final region = locationState.location?.region ?? 'kolkata';
    
    ref.read(calendarProvider.notifier).loadCalendarDay(date, region);
  }

  @override
  Widget build(BuildContext context) {
    final calendarState = ref.watch(calendarProvider);
    final locationState = ref.watch(locationStateProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: theme.brightness == Brightness.dark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF000000),
                    Color(0xFF1A1A2E),
                    Color(0xFF16213E),
                  ],
                )
              : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF667EEA),
                    Color(0xFF764BA2),
                    Color(0xFF6366F1),
                  ],
                ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(theme),
              
              // Smart Stack Widget
              Expanded(
                child: SmartStackWidget(
                  calendarState: calendarState,
                  locationState: locationState,
                ),
              ),
              
              // Bottom Navigation
              _buildBottomNavigation(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    final locationState = ref.read(locationStateProvider);
    final location = locationState.location;
    
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Menu Button
          IconButton(
            onPressed: () => _showMenu(),
            icon: Icon(
              Icons.menu,
              color: theme.textTheme.bodyLarge?.color,
              size: 28,
            ),
          ),
          
          // Location Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  location?.city ?? 'অবস্থান জানা যায়নি',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${location?.region ?? 'kolkata'.toUpperCase()} • ${_getBengaliDate(DateTime.now())}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          
          // Settings Button
          IconButton(
            onPressed: () => _showSettings(),
            icon: Icon(
              Icons.settings,
              color: theme.textTheme.bodyLarge?.color,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(ThemeData theme) {
    return AppTheme.glassContainer(
      height: 80,
      borderRadius: 20,
      margin: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(
            icon: Icons.calendar_today,
            label: 'ক্যালেন্ডার',
            isSelected: true,
            onTap: () => _navigateToCalendar(),
          ),
          _buildNavItem(
            icon: Icons.explore,
            label: 'AR কম্পাস',
            isSelected: false,
            onTap: () => _navigateToARCompass(),
          ),
          _buildNavItem(
            icon: Icons.chat,
            label: 'AI সহায়ক',
            isSelected: false,
            onTap: () => _navigateToAIAssistant(),
          ),
          _buildNavItem(
            icon: Icons.notifications,
            label: 'বিজ্ঞপ্তি',
            isSelected: false,
            onTap: () => _navigateToNotifications(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final color = isSelected 
        ? theme.colorScheme.primary 
        : theme.textTheme.bodyMedium?.color?.withOpacity(0.6);
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: color,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getBengaliDate(DateTime date) {
    final bengaliMonths = AppConstants.bengaliMonths;
    final monthIndex = (date.month - 1) % 12;
    final year = date.year - 593;
    
    return '${date.day} ${bengaliMonths[monthIndex]}, $year';
  }

  void _showMenu() {
    // Show drawer or menu
  }

  void _showSettings() {
    // Navigate to settings
  }

  void _navigateToCalendar() {
    // Navigate to calendar view
  }

  void _navigateToAIAssistant() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AIAssistantPage(),
      ),
    );
  }

  void _navigateToARCompass() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ARCompassPage(),
      ),
    );
  }

  void _navigateToNotifications() {
    // Navigate to notifications
  }
}