import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sliding_action_button/sliding_action_button.dart';

import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_event.dart';
import '../blocs/cart/cart_state.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/custom_text_field.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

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
      backgroundColor: const Color.fromRGBO(36, 44, 59, 1),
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
          decoration: const BoxDecoration(color: Color.fromRGBO(10, 23, 34, 1.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [
                        Color.fromRGBO(75, 76, 237, 1),
                        Color.fromRGBO(55, 182, 233, 1),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: const ImageIcon(
                    AssetImage('assets/icons/backward.png'),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 20),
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
      bottomSheet: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoaded) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              height: 380,
              width: size.width,
              color: const Color.fromRGBO(36, 44, 59, 1),
              child: Column(
                children: [
                  const CustomTextField(),
                  const SizedBox(height: 15),
                  Text(
                    'Your bag qualifies for free shipping',
                    style: GoogleFonts.openSans(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'subtotal',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'deliveryFee',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Discount',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            'total',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$ ${state.subtotal.toStringAsFixed(2)}',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.end,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '\$ 0',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.end,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '30%',
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.end,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            '\$ ${state.total.toStringAsFixed(2)}',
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
                  const SizedBox(height: 20),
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
                    finalSlidingActionLabel: 'Processing...',
                    squareSlidingButtonSize: 40,
                    squareSlidingButtonIcon: const Icon(
                      Icons.navigate_next_sharp,
                      color: Colors.white,
                      size: 30,
                    ),
                    squareSlidingButtonBackgroundColor: Colors.blue,
                    parentBoxBackgroundColor: const Color.fromRGBO(53, 63, 84, 1),
                    parentBoxDisableBackgroundColor: Colors.grey,
                    squareSlidingButtonRadiusValue: 8,
                    leftEdgeSpacing: 0,
                    rightEdgeSpacing: 0,
                    slideActionButtonType:
                        SlideActionButtonType.slideActionWithLoaderButton,
                    onSlideActionCompleted: () async {
                      if (state.items.isEmpty) {
                        _squareSlidToActionController.reset(0);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Cart is empty')),
                        );
                        return;
                      }
                      _squareSlidToActionController.loading();
                      await Future.delayed(const Duration(seconds: 2), () {
                        setState(() {
                          _squareSlidToActionController.reset(0);
                        });
                      }).then((_) {
                        context.push('/address');
                      });
                    },
                    onSlideActionCanceled: () {},
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CartLoaded) {
            if (state.items.isEmpty) {
              return Center(
                child: Text(
                  'Your cart is empty',
                  style: GoogleFonts.openSans(color: Colors.white, fontSize: 18),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.only(bottom: 380),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return CartItemCard(
                  cartItem: item,
                  onIncrement: () {
                    context.read<CartBloc>().add(
                          UpdateCartItemQuantity(
                            product: item.product,
                            quantity: item.quantity + 1,
                          ),
                        );
                  },
                  onDecrement: () {
                    context.read<CartBloc>().add(
                          UpdateCartItemQuantity(
                            product: item.product,
                            quantity: item.quantity - 1,
                          ),
                        );
                  },
                );
              },
            );
          } else if (state is CartError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
