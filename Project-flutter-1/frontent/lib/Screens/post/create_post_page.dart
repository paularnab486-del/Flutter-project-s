import 'package:flutter/material.dart';

void main() {
  runApp(AddPost());
}

class AddPost extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Add Post")));
  }
}
