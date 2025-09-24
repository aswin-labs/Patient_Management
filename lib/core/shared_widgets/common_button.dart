import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final Widget widget;
  final VoidCallback? onPressed;
  final double? buttonHeight;
  const CommonButton({
    super.key,
    required this.onPressed,
    required this.widget,
    this.buttonHeight = 55,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF006837)),
        onPressed: onPressed,
        child: widget,
      ),
    );
  }
}
