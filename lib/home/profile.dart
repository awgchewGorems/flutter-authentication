import 'package:authentication/Auth/LoginScreen.dart';
import 'package:authentication/home/messege.dart';
import 'package:authentication/home/setting.dart';
import 'package:authentication/services/token_service.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final TokenService tokenService = TokenService();

  @override
  Widget build(BuildContext context) {
    final tokenData = tokenService.getTokenData();
     final String roleId = tokenData?.roleId ?? '';
    // final String userName = tokenData?.userName ?? '';
    // final String roleName = tokenData?.roleName ?? '';
    print('Login response3: ${tokenData}');
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  Text(
                    tokenData?.userName ?? 'User',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    'Role: ${tokenData?.roleName ?? 'Unknown'}',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.message),
              title: const Text('Messages'),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const Messege()),
                );
              },
            ),
            if (roleId == '2023' ||
                roleId == 'A345E2E7-DF1A-4F36-9BDC-16191A442EED')
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const Setting()),
                  );
                },
              ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('logout'),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const login()),
                );
              },
            ),
          ],
        ),
      ),
     body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('User: ${tokenData?.userName ?? 'Unknown'}'),
            Text('Role: ${tokenData?.roleName ?? 'Unknown'}'),
            Text('Email: ${tokenData?.email ?? 'Unknown'}'),
            Text('User ID: ${tokenData?.userId ?? 'Unknown'}'),
           
           
          ],
        ),
      ),
    );
  }
}
