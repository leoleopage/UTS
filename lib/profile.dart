import 'package:flutter/material.dart';
import 'dashboard.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  ProfilePage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil")),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.account_circle, size: 120),
            SizedBox(height: 10),

            Text(username, style: TextStyle(fontSize: 20)),
            Text("NIM: 23670031"),
            Text("Email: $username@example.com"),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Prodi: Informatika"),
                SizedBox(width: 20),
                Text("Semester: 5"),
              ],
            ),
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Kembali ke Dashboard"),
            )
          ],
        ),
      ),
    );
  }
}
