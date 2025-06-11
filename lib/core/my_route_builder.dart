import 'package:flutter/material.dart';

class MyRouteBuilder {
  Route buildPageRoute(Widget screen, Offset offSet) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionDuration: Duration(milliseconds: 500),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        var begin = offSet;
        const end = Offset.zero;
        const curve = Curves.easeInOutCirc;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
