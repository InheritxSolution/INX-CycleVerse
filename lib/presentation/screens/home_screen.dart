import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/data_constant.dart';
import '../blocs/product/product_bloc.dart';
import '../blocs/product/product_state.dart';
import '../widgets/Navigation_bar_icon.dart';
import '../widgets/item_card.dart';
import '../widgets/offer_card.dart';
import '../widgets/option_card.dart';
import '../widgets/product_skeleton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int selectedNavBarIndex = 0;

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
          decoration: const BoxDecoration(
            color: Color.fromRGBO(10, 23, 34, 1.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'choose your bike',
                style: GoogleFonts.openSans(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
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
                  AssetImage('assets/icons/search.png'),
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
      extendBody: true,
      bottomNavigationBar: Container(
        height: 100,
        width: size.width,
        color: Colors.transparent,
        child: Stack(
          children: [
            Container(
              height: 100,
              width: size.width,
              color: Colors.transparent,
              child: ClipPath(
                clipper: NavigationBarClipper(),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(24, 28, 36, 1),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (
                      int i = 0;
                      i < DataConstant().navigationIcons.length;
                      i++
                    )
                      NavigationBarIcon(
                        isSelected: selectedNavBarIndex == i,
                        icon: DataConstant().navigationIcons[i],
                        onTap: () {
                          setState(() {
                            selectedNavBarIndex = i;
                            log(selectedNavBarIndex.toString());
                          });
                          if (i == 2) {
                            setState(() {
                              selectedNavBarIndex = 0;
                            });
                            context.push('/cart');
                          }
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: OfferCard(),
                  ),
                  Container(
                    height: 90,
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OptionCard(
                          alignment: const Alignment(0, 1),
                          isSelected: selectedIndex == 0,
                          onTap: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                        ),
                        OptionCard(
                          alignment: const Alignment(0, 0.5),
                          isSelected: selectedIndex == 1,
                          icon: 'assets/icons/battery.png',
                          onTap: () {
                            setState(() {
                              selectedIndex = 1;
                            });
                          },
                        ),
                        OptionCard(
                          alignment: const Alignment(0, 0),
                          isSelected: selectedIndex == 2,
                          icon: 'assets/icons/road.png',
                          onTap: () {
                            setState(() {
                              selectedIndex = 2;
                            });
                          },
                        ),
                        OptionCard(
                          alignment: const Alignment(0, -0.5),
                          isSelected: selectedIndex == 3,
                          icon: 'assets/icons/mountain.png',
                          onTap: () {
                            setState(() {
                              selectedIndex = 3;
                            });
                          },
                        ),
                        OptionCard(
                          alignment: const Alignment(0, -1),
                          isSelected: selectedIndex == 4,
                          icon: 'assets/icons/hel.png',
                          onTap: () {
                            setState(() {
                              selectedIndex = 4;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      if (state is ProductLoading) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 20,
                              crossAxisSpacing: 20,
                              mainAxisExtent: 250,
                            ),
                            itemCount: 4,
                            itemBuilder: (context, index) => const ProductSkeleton(),
                          ),
                        );
                      } else if (state is ProductLoaded) {
                        return MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            child: GridView.builder(
                              padding: const EdgeInsets.only(bottom: 120),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 20,
                                crossAxisSpacing: 20,
                                mainAxisExtent: 250,
                              ),
                              itemCount: state.products.length,
                              itemBuilder: (context, index) {
                                return ItemCard(
                                  product: state.products[index],
                                  onTap: () {
                                    context.push('/details', extra: {
                                      'product': state.products[index],
                                      'selectedButton': 0,
                                    });
                                  },
                                );
                              },
                            ),
                          ),
                        );
                      } else if (state is ProductError) {
                        return Center(child: Text(state.message));
                      }
                      return const SizedBox();
                    },
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 120),
                    child: Column(
                      children: [
                        Text(
                          'Developed with ❤️ by',
                          style: GoogleFonts.openSans(
                            color: Colors.white54,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Inheritx Solutions',
                          style: GoogleFonts.openSans(
                            color: Colors.blue,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyCustomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path =
        Path()
          ..moveTo(size.width * 0.7, size.height / 4)
          ..lineTo(0, size.height)
          ..lineTo(size.width, size.height)
          ..lineTo(size.width, size.height / 3)
          ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class NavigationBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path =
        Path()
          ..lineTo(0, 30)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
