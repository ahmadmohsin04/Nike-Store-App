import 'package:flutter/material.dart';
import 'package:nike/components/cart_items.dart';
import 'package:nike/models/Cart.dart';
import 'package:nike/models/Shoe.dart';
import 'package:provider/provider.dart';
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, value, child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        children: [
          // heading 
      
          Text('My Cart',style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28
          ),),

          const SizedBox(height: 10,),

          Expanded(child: ListView.builder(
            itemCount: value.getUserCart().length,
            itemBuilder: (context, index) {
            
            // get individual shoe
            Shoe individualShoe = value.getUserCart()[index];
            //return the cart items
            return CartItems(shoe: individualShoe,);
          },))
        ],
      ),
    ),);
  }
}