import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/onboarding_screen.dart';
import 'screens/citizen/home_screen.dart';
import 'screens/citizen/profile_screen.dart';
import 'screens/citizen/rewards_screen.dart';
import 'screens/citizen/report_issue_screen.dart';
import 'screens/citizen/map_view_screen.dart';
import 'screens/agent/agent_dashboard.dart';
import 'providers/language_provider.dart';
import 'providers/report_provider.dart';
import 'screens/citizen/report_issue_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => ReportProvider()),
      ],
      child: const NadifApp(),
    ),
  );
}

class NadifApp extends StatelessWidget {
  const NadifApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NadiF',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1D9E75),
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D9E75)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/auth': (context) => const AuthWrapper(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    // Attendre que les préférences soient chargées
    if (!auth.isHydrated) {
      return const SplashScreen();
    }

    // Afficher l'onboarding si c'est la première fois
    if (!auth.hasSeenOnboarding) {
      return const OnboardingScreen();
    }

    // Si pas authentifié, écran de login
    if (!auth.isAuthenticated) {
      return const LoginScreen();
    }

    // Redirection selon le rôle
    if (auth.user?['role'] == 'AGENT') {
      return const AgentDashboard();
    }

    return const MainNavigation();
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const MapViewScreen(),
    const SizedBox(), // Placeholder pour le bouton central
    const RewardsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            if (index == 2) {
              // Ouvrir l'écran de signalement en plein écran
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const ReportIssueScreen())
              );
            } else {
              setState(() => _currentIndex = index);
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF1D9E75),
          unselectedItemColor: Colors.grey[400],
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(icon: const Icon(Icons.home_outlined), activeIcon: const Icon(Icons.home), label: lang.translate('home')),
            BottomNavigationBarItem(icon: const Icon(Icons.map_outlined), activeIcon: const Icon(Icons.map), label: lang.translate('map')),
            const BottomNavigationBarItem(icon: Icon(Icons.add_circle, size: 45, color: Color(0xFF1D9E75)), label: ''),
            BottomNavigationBarItem(icon: const Icon(Icons.emoji_events_outlined), activeIcon: const Icon(Icons.emoji_events), label: lang.translate('rewards')),
            BottomNavigationBarItem(icon: const Icon(Icons.person_outline), activeIcon: const Icon(Icons.person), label: lang.translate('profile')),
          ],
        ),
      ),
    );
  }
}
