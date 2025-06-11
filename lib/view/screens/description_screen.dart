import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:cycleverse/core/my_route_builder.dart';
import 'package:cycleverse/data/data_model.dart';
import 'package:cycleverse/view/screens/bike_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class DescriptionScreen extends StatelessWidget {
  const DescriptionScreen({super.key, required this.cycle});

  final Cycle cycle;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(size.width, 120),
        child: Container(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 10,
            left: 20,
            right: 20,
            bottom: 10,
          ),
          width: size.width,
          height: 120,
          decoration: BoxDecoration(color: Color.fromRGBO(10, 23, 34, 1.0)),
          // color: Color.fromRGBO(10, 23, 34, 1.0),
          child: Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(75, 76, 237, 1),
                        Color.fromRGBO(55, 182, 233, 1),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: ImageIcon(
                    AssetImage('assets/icons/backward.png'),
                    color: Colors.white,
                  ),
                ),
              ),
              Text(
                cycle.name,
                style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Container(
            height: 120,
            width: size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromRGBO(24, 28, 36, 1),
                  Color.fromRGBO(54, 62, 81, 1),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              spacing: 30,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                myButton('description', () {
                  Navigator.of(context).push(
                    MyRouteBuilder().buildPageRoute(
                      BikeDetailScreen(cycle: cycle, selectedButton: 0),
                      Offset(0, 1),
                    ),
                  );
                }, false),
                myButton('specifications', () {
                  Navigator.of(context).push(
                    MyRouteBuilder().buildPageRoute(
                      BikeDetailScreen(cycle: cycle, selectedButton: 1),
                      Offset(0, 1),
                    ),
                  );
                }, false),
              ],
            ),
          );
        },
      ),
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              height: size.height,
              width: size.width,
              color: Color.fromRGBO(10, 23, 34, 1.0),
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
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 0,
            child: Image.asset(
              cycle.img,
              width: size.width,
              fit: BoxFit.fitWidth,
            ),
          ),
        ],
      ),
    );
  }

  Widget myButton(String title, void Function() onTap, bool isActive) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Color.fromRGBO(54, 62, 81, 1),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              offset: Offset(-20, -20),
              blurRadius: 60,
              color: Color.fromRGBO(76, 87, 112, 0.5),
              inset: true,
            ),
            BoxShadow(
              offset: Offset(20, 20),
              blurRadius: 60,
              color: Color.fromRGBO(26, 28, 37, 1.0),
              inset: true,
            ),
          ],
          // gradient: LinearGradient(
          //   colors: [
          //     Color.fromRGBO(24, 28, 36, 1),
          //     Color.fromRGBO(54, 62, 81, 1),
          //   ],
          //   begin: Alignment.bottomCenter,
          //   end: Alignment.topCenter,
          // ),
        ),
        child: Text(
          title,
          style: GoogleFonts.openSans(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.blue : Colors.white70,
          ),
        ),
      ),
    );
  }
}

class MyCustomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path =
        Path()
          ..moveTo(size.width, 0)
          ..lineTo(0, size.height)
          ..lineTo(size.width, size.height)
          ..lineTo(size.width, size.height / 3)
          ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
