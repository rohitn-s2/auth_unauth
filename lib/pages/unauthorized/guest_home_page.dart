import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class GuestHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Guest Access'),
        actions: [
          IconButton(
            icon: Icon(Icons.login),
            onPressed: () {
              authProvider.logout(); // This will redirect to login page
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_outline, size: 64, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Welcome, Guest!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'You are accessing this app as a guest user',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.info, color: Colors.orange),
                      title: Text('Limited Access'),
                      subtitle: Text('Some features may be restricted'),
                    ),
                    ListTile(
                      leading: Icon(Icons.timer, color: Colors.orange),
                      title: Text('Temporary Access'),
                      subtitle: Text('Valid for current session only'),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                authProvider.logout();
              },
              child: Text('Login for Full Access'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(200, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
