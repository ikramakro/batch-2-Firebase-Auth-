import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app_fire_base/core/utils/utils.dart';
import 'package:to_do_app_fire_base/screens/home/home_screen.dart';

class LoginViewModel extends ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future login(BuildContext context) async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showSnackBar(
        context: context,
        message: 'Please enter email and password',
        color: Colors.red,
      );
      return;
    }
    try {
      isLoading = true;
      notifyListeners();
      await Future.delayed(Duration(seconds: 2));
      await auth.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      isLoading = false;
      notifyListeners();
      showSnackBar(
        context: context,
        message: 'Login successful',
        color: Colors.green,
      );
      // Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
    } catch (e) {
      isLoading = false;
      notifyListeners();
      showSnackBar(
        context: context,
        message: 'Login failed: ${e.toString()}',
        color: Colors.red,
      );
    }
  }

  Future register(BuildContext context) async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showSnackBar(
        context: context,
        message: 'Please enter name, email and password',
        color: Colors.red,
      );
      return;
    }

    try {
      isLoading = true;
      notifyListeners();
      final user = await auth.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      firestore.collection('User').doc(user.user?.uid).set({
        'Name': nameController.text,
        'Email': emailController.text,
        'UID': user.user?.uid,
        'CreatedAt': DateTime.now(),
        'UpdatedAt': DateTime.now(),
      });
      isLoading = false;
      notifyListeners();
      showSnackBar(
        context: context,
        message: 'Register successful',
        color: Colors.green,
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      showSnackBar(
        context: context,
        message: 'Register failed: ${e.toString()}',
        color: Colors.red,
      );
    }
  }
}
