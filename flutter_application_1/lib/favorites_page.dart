import 'package:flutter/material.dart';
import 'home_page.dart';
import 'profile_page.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  int selectedIndex = 1;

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

          favoriteCard(
            "Mountain Side",
            "2–3 Person",
            "₱7,000",
            "Arayat, Pampanga",
            "assets/images/house4.jpg",
          ),

          favoriteCard(
            "Modern House",
            "5–6 Person",
            "₱13,000/Night",
            "San Fernando, Pampanga",
            "assets/images/house5.jpg",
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
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  Widget favoriteCard(String title, String person, String price, String location, String img) {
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
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(person,
                        style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),

                Container(height: 5),

                Text(price, style: const TextStyle(color: Colors.purple)),
                Text(location, style: const TextStyle(color: Colors.pink)),
              ],
            ),
          ),

          const Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(bottom: 10, right: 10),
              child: Icon(Icons.favorite, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
