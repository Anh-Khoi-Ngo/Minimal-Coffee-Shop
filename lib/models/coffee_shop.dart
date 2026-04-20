import 'package:coffee_shop/models/coffee.dart';
import 'package:flutter/material.dart';

class CoffeeShop extends ChangeNotifier {
  final List<Coffee> shop = [
    Coffee(
      name: 'Black Coffee',
      price: '5.00',
      imagePath: 'lib/coffee/coffee.png',
    ),
    Coffee(name: 'Latte', price: '5.19', imagePath: 'lib/coffee/latte.png'),
    Coffee(
      name: 'Expresso',
      price: '5.25',
      imagePath: 'lib/coffee/expresso.png',
    ),
    Coffee(
      name: 'Iced Coffee',
      price: '5.15',
      imagePath: 'lib/coffee/iced-coffee.png',
    ),
  ];

  final List<Coffee> _userCart = [];

  List<Coffee> get coffeeShop => shop;

  List<Coffee> get userCart => _userCart;

  void addItemToCart(Coffee coffee) {
    _userCart.add(coffee);
    notifyListeners();
  }

  void removeItemFromCart(Coffee coffee) {
    _userCart.remove(coffee);
    notifyListeners();
  }
}
