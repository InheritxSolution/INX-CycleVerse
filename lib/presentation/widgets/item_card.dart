import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/product.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.product, required this.onTap});

  final Product product;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: MyCustomClipper(),
      child: Stack(
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: ClipRRect(
              child: InkWell(
                onTap: onTap,
                child: Container(
                  width: 200,
                  height: 250,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(38, 45, 58, 0.3),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 7),
                      Hero(
                        tag: 'product-${product.id}',
                        child: Image.asset(
                          product.imageUrl,
                          height: 110,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      Text(
                        product.type,
                        style: GoogleFonts.openSans(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        product.name,
                        style: GoogleFonts.openSans(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '\$ ${product.price}',
                        style: GoogleFonts.openSans(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: 15,
            right: 15,
            child: ImageIcon(
              AssetImage('assets/icons/heart.png'),
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class MyCustomClipper extends CustomClipper<Path> {
  final double radius;

  MyCustomClipper({this.radius = 30});

  @override
  Path getClip(Size size) {
    final path = Path();

    final double w = size.width;
    final double h = size.height;
    final r = radius;

    path.moveTo(r, 20);

    path.lineTo(w - r, 0);
    path.quadraticBezierTo(w, 0, w, r);

    path.lineTo(w, h - r - 20);
    path.quadraticBezierTo(w, h - 20, w - r, h - 20);

    path.lineTo(r, h);
    path.quadraticBezierTo(0, h, 0, h - r);

    path.lineTo(0, r + 20);
    path.quadraticBezierTo(0, 20, r, 20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
