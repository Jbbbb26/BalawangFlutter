import 'package:flutter/material.dart';
import 'cart_page.dart'; 



class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. REMOVED APPBAR: This removes the back function and icon completely
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/aboutUs.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      const Text(
                        'About us',
                        style: TextStyle(
                          fontSize: 32,
                          fontStyle: FontStyle.italic,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // VISION SECTION
                      _buildInfoCard(
                        'Vision',
                        'To be the most loved coffee destination, sparking moments of joy and connection in every cup we serve.',
                      ),

                      const SizedBox(height: 30),

                      // MISSION SECTION
                      _buildInfoCard(
                        'Mission',
                        'Our mission is to provide high-quality, ethically sourced coffee while creating a warm, inclusive space for our community to gather and recharge.',
                      ),
                      
                      const SizedBox(height: 60),

                      // FOOTER TEXT
                     
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // 2. ADDED NAVIGATION BAR: Matches your Menu, Cart, and Profile pages
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF6F4E37),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: true,
        showUnselectedLabels: true,
       currentIndex: 2, 
        onTap: (index) {
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 1) {
            // ADD THIS: Navigates to the Cart Page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          } else if (index == 2) {
            Navigator.pop(context);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  // Helper to build the Vision/Mission cards
  Widget _buildInfoCard(String title, String description) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFFF3EED9).withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 15),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black87,
              fontFamily: 'serif',
            ),
          ),
        ],
      ),
    );
  }
}