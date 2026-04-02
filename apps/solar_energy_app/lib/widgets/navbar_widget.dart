import 'package:flutter/material.dart';
import 'package:tabler_icons/tabler_icons.dart';
import 'button_icon_widget.dart';

class NavBarWidget extends StatelessWidget implements PreferredSizeWidget {
  //Variable para poner boton o no
  final bool backButton;
  //Constructor
  const NavBarWidget({Key? key, this.backButton = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color.fromRGBO(249, 244, 234, 1),
      shadowColor: Colors.black.withOpacity(0.25),
      elevation: 4,
      toolbarHeight: 80,
      title: Image.asset('assets/images/logo.png', width: 72, height: 72),
      leading: backButton
          ? Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 20, top: 20), // Ajusta la posición
              child: ButtonIconWidget(
                backgroundColor: MaterialStateProperty.all<Color>(
                    Color.fromRGBO(250, 210, 132, 1)),
                icon: Icon(
                  TablerIcons.chevron_left,
                  color: Colors.white,
                ),
                onPressed: () => {
                  Navigator.pop(context),
                }
              )
            )
          : null,
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80);
}
