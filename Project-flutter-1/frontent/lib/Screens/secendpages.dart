import 'package:flutter/material.dart';

void main() {
  runApp(Secendpages());
}

class Secendpages extends StatelessWidget {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"), backgroundColor: Colors.yellow),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Instagram", style: TextStyle(fontSize: 30)),
            TextField(
              controller: email,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              obscureText: true,
              controller: password,
              decoration: InputDecoration(labelText: "Password"),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => {print('Submit')},
              child: Text("login"),
            ),
          ],
        ),
      ),
    );
  }
}
