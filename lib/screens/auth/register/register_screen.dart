import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Register',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),
            TextFormField(decoration: InputDecoration(labelText: 'Name')),
            SizedBox(height: 20),
            TextFormField(decoration: InputDecoration(labelText: 'Email')),
            SizedBox(height: 20),
            TextFormField(decoration: InputDecoration(labelText: 'Password')),
            SizedBox(height: 20),

            TextFormField(
              decoration: InputDecoration(labelText: 'Confirm Password'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: Text('Register')),
          ],
        ),
      ),
    );
  }
}
