import 'package:authentication/Auth/loginScreen.dart';
import 'package:authentication/home/profile.dart';
import 'package:authentication/services/AuthService%20.dart';
import 'package:authentication/services/token_service.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  final Map<String, dynamic> userData;
  const Homescreen({super.key, required this.userData});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final AuthService authService = AuthService();
  final TokenService tokenService=TokenService();
  int _currentIndex = 0;
  
  void _logout() async {
    await authService.logout();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const login())
    );
  }

  @override
  Widget build(BuildContext context) {
 final tokenData = tokenService.getTokenData();
    final String roleId = tokenData?.roleId ?? widget.userData['RoleId'] ?? '';
    final String userName = tokenData?.userName ?? widget.userData['UserName'] ?? 'User';
    final String roleName = tokenData?.roleName ?? widget.userData['RoleName'] ?? 'User';
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome ${userName} ($roleName)'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: _getRoleBasedContent(roleId),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
          if(value==1){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context)=>Profile())
            );
          }
        },
        items: const [ 
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile',
          
          ),
        ],
      ),
    );
  }

  Widget _getRoleBasedContent(String roleId) {
    // Define your actual role IDs here
    const String adminRoleId = 'A345E2E7-DF1A-4F36-9BDC-16191A442EED';
    const String teacherRoleId = 'TEACHER_ROLE_ID_HERE'; // Replace with actual teacher role ID
    const String studentRoleId = 'STUDENT_ROLE_ID_HERE'; // Replace with actual student role ID

    switch (roleId) {
      case adminRoleId:
        return _buildAdminDashboard();
      case teacherRoleId:
        return _buildTeacherDashboard();
      case studentRoleId:
        return _buildStudentDashboard();
      default:
        return _buildUserDashboard();
    }
  }

  Widget _buildAdminDashboard() {
    return const Center(child: Text("Admin Dashboard - Manage users, courses, and system settings"));
  }

  Widget _buildTeacherDashboard() {
    return const Center(
      child: Text('Teacher Dashboard - Manage classes, assignments, and grades'),
    );
  }


  Widget _buildStudentDashboard() {
    return const Center(
      child: Text('Student Dashboard - View courses, assignments, and grades'),
    );
  }

  Widget _buildUserDashboard() {
    return const Center(
      child: Text('User Dashboard - Basic access to system features'),
    );
  }
}