import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavigationBarIcon extends StatelessWidget {
  const NavigationBarIcon({
    super.key,
    required this.isSelected,
    required this.icon,
    required this.onTap,
  });

  final bool isSelected;
  final String icon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child:
          isSelected
              ? AnimatedAlign(
                duration: Duration(milliseconds: 1000),
                curve: Curves.bounceInOut,
                alignment: Alignment(0, -1.5),
                child: Stack(
                  children: [
                    SizedBox(
                      height: 75,
                      width: 70,
                      child: ClipPath(
                        clipper: MyCustomClipper(),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color.fromRGBO(75, 76, 237, 1),
                                Color.fromRGBO(55, 182, 233, 1),
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                          child: Align(
                            alignment: Alignment(0, 0.2),
                            child: Container(
                              height: 28,
                              width: 28,
                              child: SvgPicture.asset(
                                icon,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
              : SvgPicture.asset(
                icon,
                width: 20,
                height: 20,
                fit: BoxFit.fitWidth,
              ),
    );
  }
}

class MyCustomClipper extends CustomClipper<Path> {
  final double radius;

  MyCustomClipper({this.radius = 10});

  @override
  Path getClip(Size size) {
    final path = Path();

    final double w = size.width;
    final double h = size.height;
    final r = radius;

    path.moveTo(r - 6, 23);
    path.lineTo(w - r - 12, 10);

    path.quadraticBezierTo(w - r / 2, 8, w - 1, 20);

    path.lineTo(w, h - (r + 8) - 10);
    path.quadraticBezierTo(w, h - 12, w - 18, h - 10);

    path.lineTo(r + 8, h);
    path.quadraticBezierTo(0, h, 0, h - (r + 8));

    path.lineTo(0, (r + 8) + 20);
    path.quadraticBezierTo(0, 20, r + 8, 20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
