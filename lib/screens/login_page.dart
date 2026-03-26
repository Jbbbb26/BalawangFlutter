import 'package:flutter/material.dart';
import 'createaccount_page.dart';
import 'menu_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/loginPage.jpg'), 
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              children: [
                const SizedBox(height: 100),
                const Text('BEANBREW', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontFamily: 'serif')),
                const SizedBox(height: 100),
                const Text('Welcome', style: TextStyle(fontSize: 32, fontStyle: FontStyle.italic, fontFamily: 'serif')),
                const SizedBox(height: 50),
                _buildTextField('Username', false),
                const SizedBox(height: 20),
                _buildTextField('Password', true),
                const SizedBox(height: 30),
               TextButton(
                 onPressed: () {
    // This magic line connects you to the Menu Page!
                    Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const MenuPage())
                                    );
                                  },
                                  child: const Text(
                                    'Log in', 
                                    style: TextStyle(
                                      fontSize: 18, 
                                      fontWeight: FontWeight.bold, 
                                      fontStyle: FontStyle.italic, 
                                      fontFamily: 'serif', 
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateAccountPage()));
                  },
                  child: const Text('Create Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontFamily: 'serif', color: Colors.black)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, bool obscure) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, fontFamily: 'serif'),
        filled: true,
        fillColor: const Color(0xFFF3EED9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}