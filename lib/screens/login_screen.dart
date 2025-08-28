import 'package:flutter/material.dart';
import 'package:test/screens/register_screen.dart';
import 'package:test/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<LoginScreen> {
  
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          child: Column(
            children: [
           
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
                      final message = await AuthService().loginUser(
                        _emailController.text,
                        _passwordController.text,
                     
                      );

                      setState(() => _loading = false);

                      if(message != null) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
                      }else {
                        Navigator.pop(context);
                      }
                    },
                    child: Text("Login"),
                  ),

                  TextButton(onPressed: () {

                    Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
                    
                  }, child: Text("Create Account"))
            ],
          ),
        ),
      ),
    );
  }
}
