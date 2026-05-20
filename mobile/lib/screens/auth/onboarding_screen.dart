import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentIndex = 0;
  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Signaler un Problème',
      'desc': 'Prenez une photo des déchets. L\'IA de NadiF détecte automatiquement la localisation.',
      'icon': Icons.camera_alt_outlined,
    },
    {
      'title': 'Gagner des Points',
      'desc': 'Une fois validé par nos agents, vous recevez des Eco-Points sur votre compte.',
      'icon': Icons.monetization_on_outlined,
    },
    {
      'title': 'Échanger vos Points',
      'desc': 'Convertissez vos points en bons d\'achat chez nos partenaires (Marjane, Alsa, etc).',
      'icon': Icons.card_giftcard_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D9E75),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${_currentIndex + 1} / 3', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () => context.read<AuthProvider>().completeOnboarding(),
                    child: const Text('Passer', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_pages[_currentIndex]['icon'], size: 80, color: const Color(0xFF1D9E75)),
                      const SizedBox(height: 30),
                      Text(
                        _pages[_currentIndex]['title'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        _pages[_currentIndex]['desc'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) => Container(
                          width: _currentIndex == index ? 25 : 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: _currentIndex == index ? const Color(0xFF1D9E75) : Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        )),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentIndex < 2) {
                      setState(() => _currentIndex++);
                    } else {
                      context.read<AuthProvider>().completeOnboarding();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text(
                    _currentIndex == 2 ? 'COMMENCER' : 'SUIVANT',
                    style: const TextStyle(color: Color(0xFF1D9E75), fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
