import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

import 'package:popcorn_movie_app/screens/Homescreen.dart'; // Timer/Future ke liye zaroori hai

// Assuming apka HomePage class dusri file ya niche defined hai
// import 'package:your_app/home_page.dart'; 

class Welcomescreen extends StatefulWidget {
  const Welcomescreen({super.key});

  @override
  State<Welcomescreen> createState() => _Welcomescreenstate();
}

class _Welcomescreenstate extends State<Welcomescreen> {
  
  @override
  void initState() {
    super.initState();
    
    // 3 Second ka duration add kiya gaya hai
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // Agly page (HomePage) par navigate karne ke liye
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Homescreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          opacity: 0.6,
          fit: BoxFit.cover,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.center,
          child: Transform.translate(
            offset: const Offset(0, -130),
            child: Text(
              'Popcorn-Movies',
              style: GoogleFonts.gravitasOne(
                textStyle: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1.2),
                      blurRadius: 4,
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

