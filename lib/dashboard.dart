import 'package:flutter/material.dart';
import 'profile.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  DashboardPage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Saya"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications))
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Halo, $username", style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 15),

            Image.asset("assets/gmb.jpg", height: 130),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                menuItem(Icons.person, "Profil", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(username: username)
                    )
                  );
                }),
                menuItem(Icons.list, "Data", () {}),
                menuItem(Icons.settings, "Pengaturan", () {}),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget menuItem(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 40),
          SizedBox(height: 5),
          Text(text),
        ],
      ),
    );
  }
}
