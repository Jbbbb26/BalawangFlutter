import 'package:flutter/material.dart';
import 'profile_page.dart';
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/aboutUs.jpg'), // Your background file
            // THIS IS THE KEY: BoxFit.cover stretches the image 
            // to fill every corner of the screen.
            fit: BoxFit.cover, 
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE SECTION
              const Padding(
                padding: EdgeInsets.only(left: 30, top: 40),
                child: Text(
                  'Cart',
                  style: TextStyle(
                    fontSize: 36,
                    fontStyle: FontStyle.italic,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),

     bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF6F4E37),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
  
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 2) {
           
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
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
}