import 'package:flutter/material.dart';

class TabScreen extends StatelessWidget {

  const TabScreen({super.key, this.actions = const [], required this.child});

  final List<Widget> actions;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          elevation: 5.0,
          actionsPadding: EdgeInsets.only(right: 10.0),
          actions: actions,
        ),
        Expanded(
          child: child
        )
      ],
    );
  }
}