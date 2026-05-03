import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/product.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_event.dart';

class BikeDetailScreen extends StatefulWidget {
  const BikeDetailScreen({
    super.key,
    required this.product,
    required this.selectedButton,
  });

  final Product product;
  final int selectedButton;

  @override
  State<BikeDetailScreen> createState() => _BikeDetailScreenState();
}

class _BikeDetailScreenState extends State<BikeDetailScreen> {
  int selectedButton = 0;
  final pageController = PageController();

  @override
  void initState() {
    super.initState();
    selectedButton = widget.selectedButton;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (pageController.hasClients) {
        pageController.jumpToPage(widget.selectedButton);
      }
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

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
                  child: const RotatedBox(
                    quarterTurns: 3,
                    child: ImageIcon(
                      AssetImage('assets/icons/backward.png'),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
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
            decoration: const BoxDecoration(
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
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          myButton('description', () {
                            pageController.jumpToPage(0);
                            setState(() {
                              selectedButton = 0;
                            });
                          }, selectedButton == 0),
                          const SizedBox(width: 30),
                          myButton('specifications', () {
                            pageController.jumpToPage(1);
                            setState(() {
                              selectedButton = 1;
                            });
                          }, selectedButton == 1),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 220,
                        width: size.width,
                        child: PageView(
                          onPageChanged: (value) {
                            setState(() {
                              selectedButton = value;
                            });
                          },
                          controller: pageController,
                          scrollDirection: Axis.horizontal,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.product.name,
                                  style: GoogleFonts.openSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Text(
                                      widget.product.description,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Specifications',
                                  style: GoogleFonts.openSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Text(
                                      'Model: ${widget.product.name}\nCategory: ${widget.product.type}\nFrame: Lightweight Alloy\nDrivetrain: 16-speed Shimano Claris\nWeight: 9.5 kg',
                                      style: GoogleFonts.openSans(
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    decoration: const BoxDecoration(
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
                          '\$ ${widget.product.price}',
                          style: GoogleFonts.openSans(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue,
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            context.read<CartBloc>().add(
                                  AddToCart(product: widget.product),
                                );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${widget.product.name} added to cart'),
                                action: SnackBarAction(
                                  label: 'View Cart',
                                  onPressed: () => context.push('/cart'),
                                ),
                              ),
                            );
                          },
                          child: Container(
                            height: 50,
                            width: 160,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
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
          Positioned.fill(
            child: Container(
              color: const Color.fromRGBO(10, 23, 34, 1.0),
              child: ClipPath(
                clipper: MyCustomClipper(),
                child: Container(
                  decoration: const BoxDecoration(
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
            child: Hero(
              tag: 'product-${widget.product.id}',
              child: Image.asset(
                widget.product.imageUrl,
                width: size.width,
                fit: BoxFit.fitWidth,
              ),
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
          color: const Color.fromRGBO(54, 62, 81, 1),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            if (!isActive) const BoxShadow(color: Color.fromRGBO(54, 62, 81, 0.2)),
            if (!isActive)
              const BoxShadow(
                offset: Offset(-20, -20),
                blurRadius: 60,
                color: Color.fromRGBO(76, 87, 112, 0.5),
                inset: true,
              ),
            if (!isActive)
              const BoxShadow(
                offset: Offset(20, 20),
                blurRadius: 60,
                color: Color.fromRGBO(26, 28, 37, 1.0),
                inset: true,
              ),
            if (isActive)
              const BoxShadow(
                color: Colors.white,
                blurRadius: 5,
                spreadRadius: 0.2,
                offset: Offset(-0.5, -0.5),
              ),
            if (isActive)
              const BoxShadow(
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
