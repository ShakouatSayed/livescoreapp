import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:livescoreapp/utils/snack_bar_message.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign In')),
      body: Padding(
        padding: .all(16),
        child: Column(
          children: [
            TextFormField(
              controller: _emailTEController,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Email',
              ),
            ),

            TextFormField(
              controller: _passwordTEController,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Password',
              ),
            ),
            SizedBox(height: 10),
            FilledButton(onPressed: _onTapSignInButton, child: Text('Sign in')),
            TextButton(
              onPressed: _onTapSignUpButton,
              child: Text("Don't have an account ? Sign UP"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onTapSignInButton() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailTEController.text,
        password: _passwordTEController.text,
      );
      Navigator.pushNamed(context, '/home');
    } on FirebaseException catch (e) {
      showSnackBarMessage(context, e.message ?? "Something went wrong");
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }

  void _onTapSignUpButton() {
    Navigator.pushNamed(context, '/sign-up');
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
