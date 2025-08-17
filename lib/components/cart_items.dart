import 'package:flutter/material.dart';
import 'package:nike/models/Cart.dart';
import 'package:nike/models/Shoe.dart';
import 'package:provider/provider.dart';

class CartItems extends StatefulWidget {
  final Shoe shoe;
  const CartItems({super.key, required this.shoe});

  @override
  State<CartItems> createState() => _CartItemsState();
}

class _CartItemsState extends State<CartItems> {
  void removeItemFromCart() {
    try {
      Provider.of<Cart>(context, listen: false).removeItemFromCart(widget.shoe);
      print('Removed ${widget.shoe.name} from cart');
    } catch (e) {
      print('Error removing item: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Image.asset(widget.shoe.imagePath),
        title: Text(widget.shoe.name),
        subtitle: Text(widget.shoe.description),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: removeItemFromCart,
        ),
      ),
    );
  }
}