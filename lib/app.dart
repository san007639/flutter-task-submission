import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_theme.dart';
import 'features/home/data/datasources/random_user_remote_data_source.dart';
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/fetch_home_users_usecase.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/home/presentation/bloc/home_event.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/admirers/presentation/pages/admirers_page.dart';
import 'features/chat/presentation/pages/chat_page.dart';
import 'features/date_now/presentation/pages/date_now_page.dart';
import 'features/events/presentation/pages/events_page.dart';
import 'core/app_colors.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final Dio _dio;

  @override
  void initState() {
    super.initState();
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
  }

  @override
  void dispose() {
    _dio.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<HomeRepository>(
      create: (_) => HomeRepositoryImpl(
        remoteDataSource: RandomUserRemoteDataSource(dio: _dio),
      ),
      child: BlocProvider(
        create: (context) => HomeBloc(
          fetchHomeUsersUseCase: FetchHomeUsersUseCase(
            repository: context.read<HomeRepository>(),
          ),
        )..add(HomeRequested()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Rose Match',
          theme: AppTheme.theme,
          home: const MainNavigator(),
        ),
      ),
    );
  }
}

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int selectedIndex = 0;

  static const List<Widget> pages = <Widget>[
    HomePage(),
    DateNowPage(),
    AdmirersPage(),
    ChatPage(),
    EventsPage(),
  ];

  void _onTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: _BottomNavBar(
        selectedIndex: selectedIndex,
        onTap: _onTap,
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({required this.selectedIndex, required this.onTap});

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            index: 0,
            selectedIndex: selectedIndex,
            label: 'Home',
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            onTap: onTap,
          ),
          _NavItem(
            index: 1,
            selectedIndex: selectedIndex,
            label: 'Date Now',
            icon: Icons.calendar_today_outlined,
            activeIcon: Icons.calendar_today,
            onTap: onTap,
          ),
          _NavItem(
            index: 2,
            selectedIndex: selectedIndex,
            label: 'Admirers',
            icon: Icons.favorite_border,
            activeIcon: Icons.favorite,
            onTap: onTap,
          ),
          _NavItem(
            index: 3,
            selectedIndex: selectedIndex,
            label: 'Chat',
            icon: Icons.chat_bubble_outline,
            activeIcon: Icons.chat_bubble,
            onTap: onTap,
          ),
          _NavItem(
            index: 4,
            selectedIndex: selectedIndex,
            label: 'Events',
            icon: Icons.event_outlined,
            activeIcon: Icons.event,
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.onTap,
  });

  final int index;
  final int selectedIndex;
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bool isActive = selectedIndex == index;
    final color = isActive ? AppColors.accent : AppColors.textSecondary;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Padding(
        
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isActive ? activeIcon : icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
