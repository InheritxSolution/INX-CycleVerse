import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SizedBox(
      height: 50,
      width: size.width,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            width: size.width - 150,
            decoration: BoxDecoration(
              color: Color.fromRGBO(36, 44, 59, 1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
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
            ),
            child: TextField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              cursorColor: Colors.white70,
              style: GoogleFonts.openSans(color: Colors.white70),
              decoration: InputDecoration(
                hintText: 'field',
                hintStyle: GoogleFonts.openSans(color: Colors.white70),
                border: InputBorder.none,
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: 110,
              height: 50,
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
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'apply',
                style: GoogleFonts.openSans(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
