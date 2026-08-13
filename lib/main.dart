import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import 'state.dart';
import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/community_board_screen.dart';
import 'screens/passport_screen.dart';
import 'widgets/check_in_success.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const CafeQuestApp(),
    ),
  );
}

class CafeQuestApp extends StatelessWidget {
  const CafeQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CafèHop',
      debugShowCheckedModeBanner: false,
      theme: CafeQuestTheme.lightTheme,
      home: const MainNavigationWrapper(),
    );
  }
}

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    // Register check-in success listener
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = Provider.of<AppState>(context, listen: false);
      state.onCheckInSuccess = (completedQuest, unlockedBadge, checkedCafe) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => CheckInSuccessDialog(
            completedQuest: completedQuest,
            unlockedBadge: unlockedBadge,
            checkedCafe: checkedCafe,
            onExploreNext: () {
              Navigator.popUntil(context, (route) => route.isFirst);
              setState(() {
                _selectedIndex = 1; // Direct user to Explore tab
              });
            },
          ),
        );
      };
    });
  }

  void _onNavigate(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(onNavigate: _onNavigate),
      const ExploreScreen(),
      const CommunityBoardScreen(),
      const PassportScreen(),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: CafeQuestTheme.darkPlum.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: _onNavigate,
              backgroundColor: Colors.white,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: CafeQuestTheme.darkPlum,
              unselectedItemColor: CafeQuestTheme.rose.withOpacity(0.5),
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 11),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  activeIcon: Icon(Icons.home_rounded, color: CafeQuestTheme.darkPlum),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.explore_rounded),
                  activeIcon: Icon(Icons.explore_rounded, color: CafeQuestTheme.darkPlum),
                  label: 'Explore',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.forum_rounded),
                  activeIcon: Icon(Icons.forum_rounded, color: CafeQuestTheme.darkPlum),
                  label: 'Community',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.portrait_rounded),
                  activeIcon: Icon(Icons.portrait_rounded, color: CafeQuestTheme.darkPlum),
                  label: 'Passport',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
