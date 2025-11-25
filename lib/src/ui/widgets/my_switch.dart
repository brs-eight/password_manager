import 'package:flutter/material.dart';

class MySwitch extends StatelessWidget {
  const MySwitch({super.key, this.onChanged, required this.value});

  final Function(bool)? onChanged;
  final bool value;

  @override
  Widget build(BuildContext context) {
    final themeof = Theme.of(context);
    return Switch.adaptive(
      onChanged: onChanged,
      value: value,
      activeColor: themeof.colorScheme.primary,
    );
  }
}
