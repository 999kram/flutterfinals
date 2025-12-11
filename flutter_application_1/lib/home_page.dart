import 'package:flutter/material.dart';
import 'favorites_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  late final List<Widget> pages = [
    const HomePage(),
    const FavoritesPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFFD39DBC),
            child: Center(
              child: Container(
                width: 300,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Center(
                  child: Text(
                    "SEARCH",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),

          homeCard(
            "Luxury Villa",
            "5–6 Person",
            "₱10,000/Night",
            "San Fernando, Pampanga",
            "assets/images/house1.jpg",
          ),

          homeCard(
            "UP House",
            "4–5 Person",
            "₱12,000/Night",
            "Alabang, Muntinlupa City",
            "assets/images/house2.jpg",
          ),

          homeCard(
            "Modern House",
            "4–6 Person",
            "₱8,000/Night",
            "Quezon City",
            "assets/images/house3.jpg",
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        backgroundColor: const Color(0xFFD39DBC),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black45,
        onTap: (index) {
          setState(() => selectedIndex = index);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => pages[index]),
          );
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  Widget homeCard(title, person, price, location, img) {
    return Card(
      margin: const EdgeInsets.all(15),
      child: Column(
        children: [
          Image.asset(img),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                    Text(person,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        )),
                  ],
                ),
                const SizedBox(height: 5),
                Text(price, style: const TextStyle(color: Colors.purple)),
                Text(location, style: const TextStyle(color: Colors.pink)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
