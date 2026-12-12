import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'halaman_dashboard.dart';
import 'halaman_register.dart';

class HalamanLogin extends StatefulWidget {
  @override
  _HalamanLoginState createState() {
    return _HalamanLoginState();
  }
}

class _HalamanLoginState extends State<HalamanLogin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  String? errorMessage;

  Future<void> jalankanLogin() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        isLoading = false;
        errorMessage = 'Email dan password wajib diisi';
      });
      return;
    }

    try {
      final token = await ApiService.loginUser(email, password);
      await ApiService.simpanToken(token);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return HalamanDashboard(token: token);
            },
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = e.toString().replaceAll('Exception: ', '');
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.watch,
                  size: 64.0,
                  color: Colors.teal,
                ),
                SizedBox(height: 12.0),
                Text(
                  'MyTrack',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[900],
                  ),
                ),
                SizedBox(height: 4.0),
                Text(
                  'Smart Bracelet for Elderly Monitoring',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 32.0),
                if (errorMessage != null) ...[
                  Container(
                    padding: EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(color: Colors.red[300]!),
                    ),
                    child: Text(
                      errorMessage!,
                      style: TextStyle(color: Colors.red[800]),
                    ),
                  ),
                  SizedBox(height: 16.0),
                ],
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16.0),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20.0),
                ElevatedButton(
                  onPressed: isLoading ? null : () {
                    jalankanLogin();
                  },
                  child: isLoading
                      ? SizedBox(
                          height: 18.0,
                          width: 18.0,
                          child: CircularProgressIndicator(strokeWidth: 2.0),
                        )
                      : Text('Masuk'),
                ),
                SizedBox(height: 16.0),
                TextButton(
                  onPressed: () async {
                    setState(() {
                      errorMessage = null;
                    });
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return HalamanRegister();
                        },
                      ),
                    );
                  },
                  child: Text('Belum punya akun? Registrasi di sini'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
