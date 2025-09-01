import 'package:authentication/Auth/loginScreen.dart';
import 'package:authentication/services/AuthService%20.dart';
import 'package:flutter/material.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final _formkey = GlobalKey<FormState>();
  final AuthService authService = AuthService();
  bool _isLoading = false;
  String _errorMessage = '';
  String _successMessage = '';
  final TextEditingController FName = TextEditingController();
  final TextEditingController MName = TextEditingController();
  final TextEditingController LName = TextEditingController();
  final TextEditingController Email = TextEditingController();
  final TextEditingController Address = TextEditingController();
  final TextEditingController UserName = TextEditingController();
  final TextEditingController Password = TextEditingController();
  final TextEditingController CPassword = TextEditingController();

  void _register() async {
    if (_formkey.currentState!.validate()) {
      if (Password.text != CPassword.text) {
        setState(() {
          _errorMessage = 'Password do not match';
        });
      }
      return;
    }
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _successMessage = '';
    });
    final userData = {
      'FName': FName.text.trim(),
      'MName': MName.text.trim(),
      'LName': LName.text.trim(),
      'Email': Email.text.trim(),
      'Address': Address.text.trim(),
      'UserName': UserName.text.trim(),
      'Password': Password.text,
    };
    final result = await authService.register(userData);
    setState(() {
      _isLoading = false;
    });
    if (result['success'] == true) {
      setState(() {
        _successMessage = 'Register succesful yo con login';
      });
      FName.clear();
      MName.clear();
      LName.clear();
      Email.clear();
      Address.clear();
      UserName.clear();
      Password.clear();
      CPassword.clear();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const login()),
      );
    } else {
      setState(() {
        _errorMessage = result['message'] ?? 'register faild';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              TextFormField(
                controller: FName,
                decoration: const InputDecoration(labelText: 'First Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Enter First name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: MName,
                decoration: const InputDecoration(labelText: 'Middle Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Enter middle Name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: LName,
                decoration: const InputDecoration(labelText: 'Last Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your last name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: Email,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }

                  // Regular expression for email validation
                  String pattern =
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                  RegExp regex = RegExp(pattern);

                  if (!regex.hasMatch(value)) {
                    return 'Please enter a valid email address';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: Address,
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: UserName,
                decoration: const InputDecoration(labelText: 'Username'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a username';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: Password,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: CPassword,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              if (_errorMessage.isNotEmpty)
                Text(_errorMessage, style: const TextStyle(color: Colors.red)),
              if (_successMessage.isNotEmpty)
                Text(
                  _successMessage,
                  style: const TextStyle(color: Colors.green),
                ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _register,
                      child: const Text('Register'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
