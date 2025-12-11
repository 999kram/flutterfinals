import 'package:flutter/material.dart';
import 'home_page.dart';
import 'favorites_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int selectedIndex = 2;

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
          const SizedBox(height: 30),

          const Center(
            child: CircleAvatar(
              radius: 65,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
          ),

          const SizedBox(height: 10),

          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                shape: const StadiumBorder(),
              ),
              child: const Text("Edit Profile", style: TextStyle(color: Colors.black)),
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text("Name:  Joel Malupiton", style: TextStyle(fontSize: 16)),
          ),
          const Center(
            child: Text("Number/Email:  0961 321 5568", style: TextStyle(fontSize: 16)),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                onPressed: () {},
                child: const Text("PAST TRIPS"),
              ),
              OutlinedButton(
                onPressed: () {},
                child: const Text("BECOME A HOST"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: const StadiumBorder(),
              ),
              child: const Text("LOGOUT"),
            ),
          ),

          const SizedBox(height: 20),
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
}
