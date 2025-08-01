import 'package:flutter/material.dart';
import 'package:onenote/screens/notesscreen.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: Stack(
          children: [
            // WELCOME image - 100 from top
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset('assets/welcome.png', width: 200),
              ),
            ),

            // Wave shape at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                'assets/wave.png',
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width,
              ),
            ),

            // Text on top of wave
            const Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Text(
                'Where every idea\nfinds its perfect \nspace',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // Arrow icon with navigation
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotesScreen(),
                    ),
                  );
                },
                child: const Icon(
                  Icons.keyboard_arrow_right,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
