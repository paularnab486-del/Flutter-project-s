import 'package:flutter/material.dart';

void main() {
  runApp(person());
}

class person extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Profile")));
  }
}
