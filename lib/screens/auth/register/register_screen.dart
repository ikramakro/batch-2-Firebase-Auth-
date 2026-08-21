import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:to_do_app_fire_base/screens/home/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController fatherNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController nationalityController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController religionController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController domicileController = TextEditingController();
  TextEditingController cnicController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  String? gender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        backgroundColor: Color(0xff46A56C),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          TextFormField(
            controller: nameController,
            decoration: InputDecoration(hintText: 'Name'),
          ),
          TextFormField(
            controller: fatherNameController,
            decoration: InputDecoration(hintText: 'Father Name'),
          ),
          DropdownButtonFormField(
            items: [
              DropdownMenuItem(value: 'Male', child: Text('Male')),
              DropdownMenuItem(value: 'Female', child: Text('Female')),
            ],
            onChanged: (value) {
              setState(() {
                gender = value;
              });
              print(gender);
            },
          ),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(hintText: 'Email'),
          ),
          TextFormField(
            controller: passwordController,
            decoration: InputDecoration(hintText: 'Password'),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              await auth
                  .createUserWithEmailAndPassword(
                    email: emailController.text,
                    password: passwordController.text,
                  )
                  .then((value) {
                    firestore.collection('User').doc(value.user!.uid).set({
                      'Name': nameController.text,
                      'Father Name': fatherNameController.text,
                      'Email': emailController.text,
                      'Gender': gender,
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Registration Successful'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            HomeScreen(userId: value.user!.uid),
                      ),
                    );
                  })
                  .catchError((error) {
                    print(error);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 10),
                        content: Text(error.toString()),
                        backgroundColor: Colors.red,
                      ),
                    );
                  });
            },
            child: Text('Register'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff46A56C),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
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
