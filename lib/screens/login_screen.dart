import 'package:flutter/material.dart';
import 'doctors_screen.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../contract/services.dart';
import '../services/firebase_auth_service.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() {
    return _LoginScreen();
  }

}

class _LoginScreen() extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  String _message = '';
  String _error = '';

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool isNewAccount}) async {
    if (!_formKey.currentState!.validate()) return;

    final auth = ServiceScope.of(context).auth;
    final email = _emailController.text.trim();
    final password = _passController.text;
    setState(() {
      _message = '';
      _error = '';
    });

    try {
      if (isNewAccount) {
        await auth.register(email, password);
      } else {
        await auth.signIn(email, password);
      }
      if (!mounted) return;
      Navigator.push(context, MaterialPageRoute(builder: (context)=> const DoctorsScreen()));
    } on AuthFailure catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 200,
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('MediBook',
                    style: TextStyle(color: Colors.white, fontSize: 40)),
                SizedBox(width: 8),
                Icon(Icons.local_hospital, color: Colors.white,size: 40,),
              ],
            ),
            SizedBox(height: 4),
            Text('Student ID: 22P0139',
                style: TextStyle(color: Colors.white, fontSize: 20)),
          ],
        ),
      ),

      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 50,),
                TextFormField(
                  key: K.email,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Your email',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Email must contain @';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 50),
                TextFormField(
                  key: K.password,
                  controller: _passController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter Password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      key: K.signIn,
                      onPressed: () => _submit(isNewAccount: false),
                      child: const Text('Sign in'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      key: K.register,
                      onPressed: () => _submit(isNewAccount: true),
                      child: const Text('Create account'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (_error.isNotEmpty)
                  Text(
                    _error,
                    key: K.loginError,
                    style: const TextStyle(color: Colors.red),
                  ),
                if (_message.isNotEmpty) Text(_message),
              ],
            ),
          ),
        ),
      ),
    );
  }


}