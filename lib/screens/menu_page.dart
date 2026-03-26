import 'package:flutter/material.dart';
import 'profile_page.dart'; 
import 'cart_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/menuPage.jpg'), 
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
             
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'WELCOME',
                      style: TextStyle(fontSize: 28, fontStyle: FontStyle.italic, fontFamily: 'serif', fontWeight: FontWeight.bold),
                    ),
                   
GestureDetector(
  onTap: () {
   
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );
  },
  child: Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.black, width: 1),
    ),
    child: const CircleAvatar(
      backgroundColor: Color(0xFFC49A6C),
      child: Icon(Icons.person, color: Colors.black),
    ),
  ),
),
                  ],
                ),
              ),

              // SEARCH BAR
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search your favorite coffee',
                    hintStyle: const TextStyle(fontStyle: FontStyle.italic, fontFamily: 'serif'),
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFFF3EED9).withOpacity(0.9),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                  ),
                ),
              ),

              const SizedBox(height: 20),


              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('HOT COFFEE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                        const SizedBox(height: 15),
                        _buildCoffeeGrid([
                          {'name': 'Expresso', 'img': 'assets/images/espresso.jpg'},
                          {'name': 'Oat Milk\nDirty Chai', 'img': 'assets/images/dirty_chai.jpg'},
                          {'name': 'Spanish\nLatte', 'img': 'assets/images/spanish_latte_hot.jpg'},
                          {'name': 'Americano', 'img': 'assets/images/americano.jpg'},
                        ]),
                        
                        const SizedBox(height: 30),
                        
                        const Text('COLD COFFEE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                        const SizedBox(height: 15),
                        _buildCoffeeGrid([
                          {'name': 'Iced Spanish\nLatte', 'img': 'assets/images/spanish_latte_cold.jpg'},
                          {'name': 'Nitro Cold\nBrew', 'img': 'assets/images/nitro_cold_brew.jpg'},
                          {'name': 'Coffee\nSplash Dark', 'img': 'assets/images/splash_dark.jpg'},
                          {'name': 'Pandan\nLatte', 'img': 'assets/images/pandan_latte.jpg'},
                        ]),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
     bottomNavigationBar: BottomNavigationBar(
  backgroundColor: const Color(0xFF6F4E37),
  selectedItemColor: Colors.black,
  unselectedItemColor: Colors.black54,
  currentIndex: 0, 
 onTap: (index) {
  if (index == 1) {

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartPage()),
    );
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


  Widget _buildCoffeeGrid(List<Map<String, String>> items) {
    return GridView.builder(
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
  return Column(
    children: [

      SizedBox(
        height: 45, 
        child: Center(
          child: Text(
            items[index]['name']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              fontFamily: 'serif',
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
      
      const SizedBox(height: 8),

      Expanded(
        child: AspectRatio(
          aspectRatio: 1.0, 
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset(
              items[index]['img']!, 
              fit: BoxFit.cover, 
            ),
          ),
        ),
      ),
    ],
  );
},
    );
  }
}