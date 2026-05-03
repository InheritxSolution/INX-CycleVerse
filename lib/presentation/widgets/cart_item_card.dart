import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/cart_item.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.cartItem,
    required this.onIncrement,
    required this.onDecrement,
  });

  final CartItem cartItem;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      alignment: Alignment.center,
      width: size.width,
      decoration: const BoxDecoration(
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
            padding: const EdgeInsets.all(10),
            alignment: Alignment.center,
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color.fromRGBO(76, 87, 112, 1),
            ),
            child: Image.asset(cartItem.product.imageUrl),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                cartItem.product.name,
                style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 240,
                child: Row(
                  children: [
                    Text(
                      '\$ ${cartItem.product.price}',
                      style: GoogleFonts.openSans(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onIncrement,
                      child: myButton(
                        Icons.add,
                        const LinearGradient(
                          colors: [
                            Color.fromRGBO(75, 76, 237, 1),
                            Color.fromRGBO(55, 182, 233, 1),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text('${cartItem.quantity}', style: GoogleFonts.openSans(color: Colors.white)),
                    const SizedBox(width: 15),
                    InkWell(
                      onTap: onDecrement,
                      child: myButton(
                        Icons.remove,
                        const LinearGradient(
                          colors: [
                            Color.fromRGBO(24, 28, 36, 1),
                            Color.fromRGBO(54, 62, 81, 1),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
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
