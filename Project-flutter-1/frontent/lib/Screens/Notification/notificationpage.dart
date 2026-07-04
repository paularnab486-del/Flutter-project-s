import 'package:flutter/material.dart';

void main() {
  runApp(notifications());
}

class notifications extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification"), centerTitle: true),
    );
  }
}
