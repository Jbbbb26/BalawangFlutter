import 'package:flutter/material.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/HomePage.jpg'), 
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            const Spacer(flex: 4),
            const Text('BEANBREW', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontFamily: 'serif')),
            const SizedBox(height: 50),
            const Text('Welcome', style: TextStyle(fontSize: 32, fontStyle: FontStyle.italic, fontFamily: 'serif')),
            const SizedBox(height: 20),
            const Text('"Your daily dose,\nbrewed to order."', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, fontFamily: 'serif')),
            const Spacer(flex: 3),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF3EED9),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Order Now', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontFamily: 'serif')),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}