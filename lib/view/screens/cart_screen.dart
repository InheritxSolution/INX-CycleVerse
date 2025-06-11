import 'dart:developer';

import 'package:cycleverse/core/data_constant.dart';
import 'package:cycleverse/view/screens/address_screen.dart';
import 'package:cycleverse/view/widgets/cart_item_card.dart';
import 'package:cycleverse/view/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sliding_action_button/sliding_action_button.dart';
// import 'package:slider_button/slider_button.dart';

class CartScreen extends StatefulWidget {
  CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final SlideToActionController _squareSlidToActionController =
      SlideToActionController();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color.fromRGBO(36, 44, 59, 1),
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
                'My Shopping Cart',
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
        enableDrag: false,
        onClosing: () {},
        builder: (context) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            height: 380,
            width: size.width,
            color: Color.fromRGBO(36, 44, 59, 1),
            child: Column(
              children: [
                CustomTextField(),
                SizedBox(height: 15),
                Text(
                  'Your bag qualifies for free shipping',
                  style: GoogleFonts.openSans(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'subtotal',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'deliveryFee',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Discount',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'total',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$ 8999.99',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.end,
                        ),
                        Text(
                          '\$ 0',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.end,
                        ),
                        Text(
                          '30%',
                          style: GoogleFonts.openSans(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.end,
                        ),
                        SizedBox(height: 5),
                        Text(
                          '\$ 8999.99',
                          style: GoogleFonts.openSans(
                            fontSize: 20,
                            color: Colors.blue,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SquareSlideToActionButton(
                  width: 200,
                  height: 40,
                  slideToActionController: _squareSlidToActionController,
                  parentBoxRadiusValue: 8,
                  initialSlidingActionLabel: 'Checkout',
                  initialSlidingActionLabelTextStyle: GoogleFonts.openSans(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  finalSlidingActionLabel: 'Added To Basket',
                  squareSlidingButtonSize: 40,
                  squareSlidingButtonIcon: const Icon(
                    Icons.navigate_next_sharp,
                    color: Colors.white,
                    size: 30,
                  ),
                  squareSlidingButtonBackgroundColor: Colors.blue,
                  parentBoxBackgroundColor: Color.fromRGBO(53, 63, 84, 1),
                  parentBoxDisableBackgroundColor: Colors.grey,
                  squareSlidingButtonRadiusValue: 8,
                  leftEdgeSpacing: 0,
                  rightEdgeSpacing: 0,
                  slideActionButtonType:
                      SlideActionButtonType.slideActionWithLoaderButton,
                  onSlideActionCompleted: () async {
                    _squareSlidToActionController.loading();
                    await Future.delayed(const Duration(seconds: 2), () {
                      setState(() {
                        _squareSlidToActionController.reset(0);
                      });
                    }).then((_) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => AddressScreen(),
                        ),
                      );
                    });
                  },
                  onSlideActionCanceled: () {},
                ),
                // SliderButton(
                //   action: ()async{
                //     Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddressScreen(),));
                //     return false;
                //
                //   },
                //   label: Text(
                //     "Checkout!",
                //     style: TextStyle(
                //       color: Color(0xff4a4a4a),
                //       fontWeight: FontWeight.w500,
                //       fontSize: 17,
                //     ),
                //   ),
                //   icon: Center(
                //     child: Icon(
                //       Icons.navigate_next_sharp,
                //       color: Colors.white,
                //       size: 40.0,
                //       semanticLabel: 'Text to announce in accessibility modes',
                //     ),
                //   ),
                //   height: 60,
                //   width: 180,
                //   radius: 10,
                //   buttonColor: Colors.blue,
                //   backgroundColor: Color.fromRGBO(54, 62, 81, 1),
                //   baseColor: Colors.white,
                // ),
              ],
            ),
          );
        },
      ),
      body: ListView(
        padding: EdgeInsets.only(bottom: 380),
        children:
            DataConstant().data
                .map((cycle) => CartItemCard(cycle: cycle))
                .toList(),
      ),
    );
  }
}
