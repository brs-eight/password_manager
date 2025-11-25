import 'package:flutter/material.dart';

class MyTextButton extends StatelessWidget {
  const MyTextButton({
    super.key,
    required this.onTap,
    this.envelope = const SizedBox(),
    this.buttonTextWidget = const Text('Placeholder'),
    this.buttonBackgroundColor,
  });
  final VoidCallback? onTap;
  final Widget envelope;
  final Widget buttonTextWidget;
  final Color? buttonBackgroundColor;
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        envelope,
        Container(
          padding: EdgeInsets.all(8),
          child: TextButton(
            onPressed: onTap,
            style: Theme.of(context).textButtonTheme.style?.copyWith(
              backgroundColor: WidgetStatePropertyAll(buttonBackgroundColor),
              // shape: WidgetStatePropertyAll(
              //   RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              // ),
            ),
            child: buttonTextWidget,
          ),
        ),
      ],
    );
  }
}
