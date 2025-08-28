import 'package:flutter/material.dart';
import 'package:test/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: AuthService().getUserData(),
      builder: (context, snapshot) {
        if(!snapshot.hasData){
          return Scaffold( 
            body: Center(child: CircularProgressIndicator(),),
          );
        }

        final userData = snapshot.data!;
        return Scaffold(
          appBar: AppBar(
            title: Text("Welcome ${userData["name"]}"),
            actions: [
              IconButton(onPressed: () {
                AuthService().logout();
              }, icon: Icon(Icons.logout))
            ],
          ),

          body: Center(
            child: Text("Email: ${userData["email"]}"),
          ),

        );

      },
    );
  }
}
