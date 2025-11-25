import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    this.keyboardType = TextInputType.text,
    this.maxLines,
    this.onSubmitted,
    this.textEditingController,
    this.hintText,
    this.inputFormatters,
    this.isUnderlineType = false,
    this.icon,
    this.stackAlignment = Alignment.centerLeft,
  });
  final Function(String?)? onSubmitted;
  final TextInputType keyboardType;
  final int? maxLines;
  final TextEditingController? textEditingController;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final bool isUnderlineType;
  final Widget? icon;
  final Alignment stackAlignment;
  @override
  Widget build(BuildContext context) {
    final themeof = Theme.of(context);
    return Stack(
      alignment: stackAlignment,
      children: [
        TextField(
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          maxLines: maxLines,
          onSubmitted: onSubmitted,
          controller: textEditingController,

          decoration: isUnderlineType
              ? InputDecoration(
                  border: UnderlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(width: 0.7),
                  ),
                  helperText: hintText,
                  helperStyle: themeof.textTheme.displayMedium?.copyWith(
                    color: themeof.colorScheme.secondary,
                  ),
                  fillColor: Colors.transparent,
                )
              : InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  fillColor: themeof.colorScheme.surface,
                  hintText: hintText,
                  hintStyle: themeof.textTheme.displayMedium?.copyWith(
                    color: themeof.colorScheme.secondary,
                  ),
                ),
        ),
        icon ?? SizedBox(),
      ],
    );
  }
}
