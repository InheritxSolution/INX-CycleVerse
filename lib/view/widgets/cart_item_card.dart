import 'package:cycleverse/data/data_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.cycle});

  final Cycle cycle;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      alignment: Alignment.center,
      width: size.width,
      decoration: BoxDecoration(
        color: Color.fromRGBO(36, 44, 59, 1),
        border: Border(
          bottom: BorderSide(width: 1, color: Color.fromRGBO(76, 87, 112, 1)),
        ),
      ),
      child: Row(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            alignment: Alignment.center,
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.fromRGBO(76, 87, 112, 1),
            ),
            child: Image.asset(cycle.img),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                cycle.name,
                style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: 240,
                child: Row(
                  children: [
                    Text(
                      '\$ ${cycle.price}',
                      style: GoogleFonts.openSans(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    myButton(
                      Icons.add,
                      LinearGradient(
                        colors: [
                          Color.fromRGBO(75, 76, 237, 1),
                          Color.fromRGBO(55, 182, 233, 1),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    SizedBox(width: 15),
                    Text('2', style: GoogleFonts.openSans(color: Colors.white)),
                    SizedBox(width: 15),
                    myButton(
                      Icons.remove,
                      LinearGradient(
                        colors: [
                          Color.fromRGBO(24, 28, 36, 1),
                          Color.fromRGBO(54, 62, 81, 1),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }

  Widget myButton(IconData icon, Gradient gradient) {
    return Container(
      height: 32,
      width: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
