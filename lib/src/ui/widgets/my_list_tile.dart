import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({super.key, this.title});

  final Widget? title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: title,
    );
  }
}