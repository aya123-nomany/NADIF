import 'package:flutter/material.dart';

class AgentDashboard extends StatelessWidget {
  const AgentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Field Agent Console', style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500)),
              const Text('Today\'s Tasks', style: TextStyle(color: Color(0xFF1F2937), fontSize: 26, fontWeight: FontWeight.w900)),
              const SizedBox(height: 30),

              // Status Overview
              Row(
                children: [
                  _buildStatusCard(Icons.report_problem_outlined, '3', 'Pending', const Color(0xFFFFF7ED), Colors.orange),
                  const SizedBox(width: 15),
                  _buildStatusCard(Icons.navigation_outlined, '1', 'Active', const Color(0xFFEFF6FF), Colors.blue),
                  const SizedBox(width: 15),
                  _buildStatusCard(Icons.check_circle_outline, '8', 'Completed', const Color(0xFFF0FDF4), Colors.green),
                ],
              ),
              const SizedBox(height: 35),

              // Assigned Route Card
              const Text('Assigned Route', style: TextStyle(color: Color(0xFF1F2937), fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ROUTE ID: #RD-2024', style: TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                            SizedBox(height: 5),
                            Text('Secteur Gauthier', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: const Color(0xFF1D9E75), borderRadius: BorderRadius.circular(20)),
                          child: const Text('Optimized', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Column(
                          children: [
                            const CircleAvatar(radius: 4, backgroundColor: Colors.white),
                            Container(width: 2, height: 35, color: Colors.white12),
                            const CircleAvatar(radius: 4, backgroundColor: Color(0xFF1D9E75)),
                          ],
                        ),
                        const SizedBox(width: 15),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Start: Depot Central', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                            SizedBox(height: 15),
                            Text('Next Stop: Rue Taha Houssine', style: TextStyle(color: Colors.white60, fontSize: 13)),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1D9E75),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      ),
                      child: const Text('Start Navigation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 35),

              // Smart Bin Alerts
              const Text('Urgent Alerts', style: TextStyle(color: Color(0xFF1F2937), fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.red[100]!),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(15)),
                      child: const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
                    ),
                    const SizedBox(width: 15),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Bin Overflowing', style: TextStyle(color: Color(0xFF7F1D1D), fontWeight: FontWeight.w900, fontSize: 16)),
                          Text('Bin #SB-102 • 98% Full', style: TextStyle(color: Color(0xFF991B1B), fontSize: 12)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.red[200]!)),
                      ),
                      child: const Text('GO NOW', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard(IconData icon, String value, String label, Color bg, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(value, style: TextStyle(color: color.withOpacity(0.8), fontSize: 24, fontWeight: FontWeight.w900)),
            Text(label, style: TextStyle(color: color.withOpacity(0.6), fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
