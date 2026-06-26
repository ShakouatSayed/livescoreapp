import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:livescoreapp/utils/snack_bar_message.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  bool _signUpInProgress = false;

  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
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
            Visibility(
              visible: _signUpInProgress == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: FilledButton(
                onPressed: _onTapSignUpButton,
                child: Text('Sign up'),
              ),
            ),
            TextButton(
              onPressed: _onTapSignInButton,
              child: Text("Already have an account ? Sign In"),
            ),
          ],
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pop(context);
  }

  Future<void> _onTapSignUpButton() async {
    // todo : form validation
    // Create new user with email and password

    try {
      _signUpInProgress = true;
      setState(() {});
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: _emailTEController.text,
        password: _passwordTEController.text,
      );
      _clearTextFields();
      showSnackBarMessage(context, 'New User created!');
    } on FirebaseException catch (e) {
      if (e.code == 'email-alredy-in-use') {
        //TODO : Do whatever you went
      }
      debugPrint(e.stackTrace.toString());
      debugPrint(e.code);
      showSnackBarMessage(context, e.message ?? 'Something went wrong !');
    } on Exception catch (e) {
      debugPrint(e.toString());
    } finally {
      _signUpInProgress = false;
      setState(() {});
    }
  }

  void _clearTextFields() {
    _emailTEController.clear();
    _passwordTEController.clear();
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
