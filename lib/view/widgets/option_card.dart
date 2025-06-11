import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.alignment,
    required this.isSelected,
    this.icon,
    required this.onTap,
  });

  final Alignment alignment;
  final bool isSelected;
  final String? icon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    double blur = !isSelected ? 20 : 0;

    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: alignment,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                child: Container(
                  alignment: Alignment.center,
                  height: 55,
                  width: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: !isSelected ? Color.fromRGBO(38, 45, 58, 0.3) : null,
                    gradient:
                        isSelected
                            ? LinearGradient(
                              colors: [
                                Color.fromRGBO(75, 76, 237, 1),
                                Color.fromRGBO(55, 182, 233, 1),
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            )
                            : null,
                  ),
                  child:
                      icon == null
                          ? Text(
                            'all',
                            style: GoogleFonts.openSans(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          )
                          : ImageIcon(AssetImage(icon!), color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
