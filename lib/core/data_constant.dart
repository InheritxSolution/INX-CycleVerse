import 'package:cycleverse/data/data_model.dart';

class DataConstant {
  final List<Cycle> data = [
    Cycle(
      img: 'assets/cycle2.png',
      name: 'PEUGEOT-LR01',
      type: 'Road Bike',
      price: '1999.99',
    ),
    Cycle(
      img: 'assets/helmet.png',
      name: 'SMITH-Trade',
      type: 'Road-Helmet',
      price: '120',
    ),
    Cycle(
      img: 'assets/cycle3.png',
      name: 'PILOT-CHROMOLY 520',
      type: 'Road Bike',
      price: '3999.99',
    ),
    Cycle(
      img: 'assets/cycle.png',
      name: 'SMITH-CHROMOLY 780',
      type: 'PEUGEOT-LR01',
      price: '4999.99',
    ),
  ];

  final List<String> navigationIcons = [
    'assets/icons/bicycle.svg',
    'assets/icons/map.svg',
    'assets/icons/cart.svg',
    'assets/icons/person.svg',
    'assets/icons/doc.svg',
  ];
}
