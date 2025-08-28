import 'package:flutter/material.dart';
import 'package:test/services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
              ),

              SizedBox(height: 20),

              _loading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                    onPressed: () async {
                      setState(() => _loading = true);
                      final message = await AuthService().registerUser(
                        _emailController.text,
                        _passwordController.text,
                        _nameController.text,
                      );

                      setState(() => _loading = false);

                      if(message != null) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
                      }else {
                        Navigator.pop(context);
                      }
                    },
                    child: Text("Register"),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
