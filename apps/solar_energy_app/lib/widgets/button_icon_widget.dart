import 'package:flutter/material.dart';

class ButtonIconWidget extends StatelessWidget {
  final Color color;
  final Icon icon;
  final MaterialStateProperty<Color> backgroundColor;
  final Function onPressed;

  const ButtonIconWidget({
    Key? key,
    this.color = Colors.black,
    required this.backgroundColor,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: icon,
      style: ButtonStyle(
          backgroundColor: backgroundColor,
          iconColor: MaterialStateProperty.all<Color>(color),
          //padding: MaterialStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.all(0)),
          shadowColor:
              MaterialStateProperty.all<Color>(Color.fromRGBO(0, 0, 0, 1)),
          elevation: MaterialStateProperty.all<double>(4)),
      onPressed: () => onPressed(),
    );
  }
}
