import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:cycleverse/data/data_model.dart';
import 'package:google_fonts/google_fonts.dart';

class BikeDetailScreen extends StatefulWidget {
  const BikeDetailScreen({
    super.key,
    required this.cycle,
    required this.selectedButton,
  });

  final Cycle cycle;
  final int selectedButton;

  @override
  State<BikeDetailScreen> createState() => _BikeDetailScreenState();
}

class _BikeDetailScreenState extends State<BikeDetailScreen> {
  @override
  void initState() {
    super.initState();
    setState(() {
      selectedButton = widget.selectedButton;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (pageController.hasClients) {
        pageController.jumpToPage(widget.selectedButton);
      }
    });
  }

  int selectedButton = 0;

  final pageController = PageController(
    initialPage: 0,
    viewportFraction: 1,
    keepPage: true,
  );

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
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: ImageIcon(
                      AssetImage('assets/icons/backward.png'),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Text(
                'choose your bike',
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
            height: 440,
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
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 15, right: 15, top: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Row(
                        spacing: 30,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          myButton('description', () {
                            pageController.jumpToPage(0);
                            setState(() {
                              selectedButton = 0;
                            });
                          }, selectedButton == 0),
                          myButton('specifications', () {
                            pageController.jumpToPage(1);
                            setState(() {
                              selectedButton = 1;
                            });
                          }, selectedButton == 1),
                        ],
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 220,
                        width: size.width,
                        child: PageView.custom(
                          onPageChanged: (value) {
                            setState(() {
                              selectedButton = value;
                            });
                          },
                          controller: pageController,
                          scrollDirection: Axis.horizontal,
                          childrenDelegate: SliverChildListDelegate([
                            Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.cycle.name,
                                  style: GoogleFonts.openSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(
                                  height: 180,
                                  child: SingleChildScrollView(
                                    child: Text(
                                      'The LR01 uses the same design as the most iconic bikes from PEUGEOT Cycles\' 130-year history and combines it with agile, dynamic performance that\'s perfectly suited to navigating today\'s cities. As well as a lugged steel frame and iconic PEUGEOT black-and-white chequer design, this city bike also features a 16-speed Shimano Claris drivetrain.',
                                      style: GoogleFonts.openSans(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.cycle.name,
                                  style: GoogleFonts.openSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(
                                  height: 180,
                                  child: SingleChildScrollView(
                                    child: Text(
                                      'Te design as the most iconic bikes from PEUGEOT Cycles\' 130-year history and combines it with agile, dynamic performance that\'s perfectly suited to navigating today\'s cities. As well as a lugged steel frame and iconic PEUGEOT black-and-white chequer design, this city bike also features a 16-speed Shimano Claris drivetrain.',
                                      style: GoogleFonts.openSans(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(36, 44, 59, 1),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '\$ ${widget.cycle.price}',
                          style: GoogleFonts.openSans(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue,
                          ),
                        ),
                        Spacer(),
                        Container(
                          height: 50,
                          width: 160,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color.fromRGBO(75, 76, 237, 1),
                                Color.fromRGBO(55, 182, 233, 1),
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Add to Cart',
                            style: GoogleFonts.openSans(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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
            bottom: 440,
            child: Image.asset(
              widget.cycle.img,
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
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            if (!isActive) BoxShadow(color: Color.fromRGBO(54, 62, 81, 0.2)),
            if (!isActive)
              BoxShadow(
                offset: Offset(-20, -20),
                blurRadius: 60,
                color: Color.fromRGBO(76, 87, 112, 0.5),
                inset: true,
              ),
            if (!isActive)
              BoxShadow(
                offset: Offset(20, 20),
                blurRadius: 60,
                color: Color.fromRGBO(26, 28, 37, 1.0),
                inset: true,
              ),
            if (isActive)
              BoxShadow(
                color: Colors.white,
                blurRadius: 5,
                spreadRadius: 0.2,
                offset: const Offset(-0.5, -0.5),
              ),

            if (isActive)
              BoxShadow(
                blurRadius: 6,
                spreadRadius: 3,
                color: Colors.black,
                offset: Offset(3, 3),
              ),
          ],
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
