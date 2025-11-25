import 'package:flutter/material.dart';

class MyCircleProgressIndicator extends StatelessWidget {
  const MyCircleProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator.adaptive(
      backgroundColor: Theme.of(context).primaryColor,
    );
  }
}