import 'package:flutter/material.dart';
import 'package:nike/models/Shoe.dart';

class Cart extends ChangeNotifier {

  //list of shoes for sale
  List <Shoe> shoeShop = [
    Shoe(name: 'Vapor 16 Pro',
        price: '240',
        imagePath: 'lib/photos/1.png',
        description: 'Firm-Ground Low-Top Football Boot'),

       Shoe(name: 'Nike Total 90',
        price: '99.99',
        imagePath: 'lib/photos/Untitled.png',
        description: 'Custom AG-Pro Low-Top Football Boot'),

        Shoe(name: 'Mercurial Superfly',
        price: '254.99',
        imagePath: 'lib/photos/3.png',
        description: 'Artificial-Grass High-Top Football Boot'),

        Shoe(name: 'Nike Jr. Phantom 6',
        price: '109.99',
        imagePath: 'lib/photos/2.png',
        description: 'Multi-ground Football Boot'),
  ];
  //list of items in user cart
  List <Shoe> userCart = [];
  // get list of shoes for sale
  List <Shoe> getShoeList () {
    return shoeShop;
  }
  // get cart
  List <Shoe> getUserCart() {
    return userCart;
  }
  // add items to cart
  void addItemToCart (Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }
  //remove items from cart
  void removeItemFromCart (Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }
}