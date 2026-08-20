import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(10.0),
        children: [
          Column(
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'Create account',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('Name', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 5),

              SizedBox(
                width: 425,
                child: Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Name',

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Father Name',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Father Name',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Address',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'abc address',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('Phone', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Phone',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Nationality',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Nationality',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('Gender', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'gender',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Religion',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'religion',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('City', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'city',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Domicile',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'domicile',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('CNIC', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 425,
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'CNIC',

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(height: 50),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text('Email', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'abc@gmail.com',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),
              TextFormField(
                obscureText: !isPasswordVisible,
                controller: passwordController,
                decoration: InputDecoration(
                  hintText: 'Must be 8 Characters',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  SizedBox(width: 7),
                  Text(
                    'Confirm Password',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              SizedBox(height: 10),
              TextFormField(
                obscureText: !isConfirmPasswordVisible,

                controller: passwordController,
                decoration: InputDecoration(
                  hintText: 'Repeat Password',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
              SizedBox(
                height: 55,
                width: 425,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff46A56C),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    await auth
                        .createUserWithEmailAndPassword(
                          email: emailController.text,
                          password: passwordController.text,
                        )
                        .then((val) {
                          showtoast('success', Colors.green);
                        });
                  },
                  child: Text('Register', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

showtoast(String message, Color color) {
  return Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.CENTER,
    timeInSecForIosWeb: 1,
    backgroundColor: color,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}
