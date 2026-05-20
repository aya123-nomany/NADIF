import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/logo_widget.dart';
import '../../widgets/card_widget.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  final List<Map<String, dynamic>> rewards = const [
    {
      'id': '1',
      'title': 'Bon d\'achat 50 DH',
      'partner': 'Marjane',
      'points': 500,
      'image': 'https://seeklogo.com/images/M/marjane-logo-3066C02844-seeklogo.com.png'
    },
    {
      'id': '2',
      'title': 'Recharge 20 DH',
      'partner': 'Inwi/IAM',
      'points': 200,
      'image': 'https://upload.wikimedia.org/wikipedia/commons/d/d4/Inwi_logo.png'
    },
    {
      'id': '3',
      'title': 'Ticket de Bus Gratuit',
      'partner': 'Alsa',
      'points': 100,
      'image': 'https://www.alsa.ma/o/alsa-theme/images/alsa_logo.png'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: lang.isRTL ? TextDirection.rtl : TextDirection.ltr,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Points Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(25, 60, 25, 80),
                decoration: const BoxDecoration(
                  color: Color(0xFF1D9E75),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                ),
                child: Column(
                  children: [
                    const LogoWidget(size: 40, showText: false),
                    const SizedBox(height: 30),
                    Text(
                      lang.translate('points_balance'),
                      style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, letterSpacing: 2),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          user?['points']?.toString() ?? '1,250',
                          style: const TextStyle(color: Colors.white, fontSize: 50, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'PTS',
                          style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Level Info Card
              Transform.translate(
                offset: const Offset(0, -30),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1D9E75).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.star, color: Color(0xFF1D9E75)),
                      ),
                      const SizedBox(width: 15),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Niveau Argent', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                          Text('Plus que 250 pts pour le niveau Or', style: TextStyle(color: Colors.white54, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Ranking Section (Podium)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lang.translate('ranking'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1F2937))),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildPodiumItem('Amine', '2.1k', 2, 80),
                        _buildPodiumItem('Sara', '2.5k', 1, 100),
                        _buildPodiumItem('Youssef', '1.9k', 3, 70),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Rewards List
              Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bons & Cadeaux', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1F2937))),
                    const SizedBox(height: 20),
                    ...rewards.map((item) => _buildRewardItem(item)),
                  ],
                ),
              ),

              // Partners Info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: const Color(0xFF1D9E75).withOpacity(0.1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.card_giftcard, size: 40, color: Color(0xFF1D9E75)),
                      const SizedBox(height: 15),
                      const Text('Sponsorisez NadiF', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 5),
                      const Text(
                        'Vous êtes un commerçant ? Rejoignez notre réseau de partenaires.',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1D9E75),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text('En savoir plus', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPodiumItem(String name, String points, int rank, double height) {
    Color medalColor = rank == 1 ? const Color(0xFFFFD700) : (rank == 2 ? const Color(0xFFC0C0C0) : const Color(0xFFCD7F32));
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: 80,
              height: height,
              decoration: BoxDecoration(
                color: const Color(0xFF1D9E75).withOpacity(0.1 * (4 - rank)),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              ),
            ),
            Positioned(
              top: -10,
              child: Icon(Icons.workspace_premium, color: medalColor, size: 30),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        Text('$points pts', style: const TextStyle(color: Color(0xFF1D9E75), fontWeight: FontWeight.w900, fontSize: 12)),
      ],
    );
  }

  Widget _buildRewardItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: CardWidget(
        padding: const EdgeInsets.all(12),
        borderRadius: 25,
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.network(item['image'], fit: BoxFit.contain),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title'], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  Text(item['partner'], style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.confirmation_number_outlined, size: 14, color: Color(0xFF1D9E75)),
                      const SizedBox(width: 4),
                      Text('${item['points']} PTS', style: const TextStyle(color: Color(0xFF1D9E75), fontWeight: FontWeight.w900, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
