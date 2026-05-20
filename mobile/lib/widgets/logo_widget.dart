import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LogoWidget extends StatelessWidget {
  final double size;
  final Color color;
  final bool showText;

  const LogoWidget({
    super.key,
    this.size = 100,
    this.color = Colors.white,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/logo.jpg',
              fit: BoxFit.cover,
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 10),
          Text(
            'NadiF',
            style: GoogleFonts.poppins(
              color: color,
              fontSize: size * 0.4,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.5,
            ),
          ),
          Text(
            'CLEAN CITY, SMART LIFE',
            style: GoogleFonts.poppins(
              color: color.withOpacity(0.7),
              fontSize: size * 0.1,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ],
    );
  }
}
