import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.person, color: Colors.blue),
                title: Text('Name'),
                subtitle: Text(user?.name ?? 'N/A'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.blue),
                title: Text('Mobile Number'),
                subtitle: Text(user?.mobileNumber ?? 'N/A'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.badge, color: Colors.blue),
                title: Text('User Type'),
                subtitle: Text('Authenticated User'),
                trailing: Icon(Icons.verified, color: Colors.green),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await authProvider.logout();
              },
              child: Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
