import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:80),
      child: Drawer(
        // Set elevation to ensure it stays below the app bar
        elevation: 0,
        // Set width to leave space for the app bar
        width: MediaQuery.of(context).size.width * 0.6,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Add padding at the top to account for the app bar height
            SizedBox(
              
             height: 80,
              child: DrawerHeader(
                margin: EdgeInsets.zero,
                padding: EdgeInsets.zero,
                decoration: const BoxDecoration(color: Colors.blue),
                child: Center(
                  child: Text(
                    'Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
            ),
            const ListTile(
              leading: Icon(Icons.nights_stay),
              title: Text('Dark Mode'),
            ),
            const ListTile(
              leading: Icon(Icons.map),
              title: Text('Route Mark'),
            ),
            const ListTile(
              leading: Icon(Icons.help),
              title: Text('Guide'),
            ),
            const ListTile(
              leading: Icon(Icons.star),
              title: Text('Feedback'),
            ),
          ],
        ),
      ),
    );
  }
}
