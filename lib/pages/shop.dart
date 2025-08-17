import 'package:flutter/material.dart';
import 'package:nike/components/shoe_tile.dart';
import 'package:nike/models/Cart.dart';
import 'package:nike/models/Shoe.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {

  void addShoeToCart (Shoe shoe){
    Provider.of<Cart>(context,listen: false).addItemToCart(shoe);
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text('Successfully Added!'),
      content: Text('Check your cart'),
    ),);
  }
  @override
  Widget build(BuildContext context) {
    return Consumer <Cart>(builder: (context, value, child) => Column(
     children: [
       // search bar
        Container(
          padding: EdgeInsets.all(12),
  
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Search" , style: TextStyle(
                color: Colors.grey
              ),),
              Icon(Icons.search , color: Colors.grey,)
            ],
          )
        ),

      //text

      Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Text("everybody flies, some fly longer than the others" , style: TextStyle(color: Colors.grey[600]),),
      ),

      // hot picks

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
          Text("Hot Picks 🔥",style: TextStyle(fontWeight: FontWeight.bold , fontSize: 28)),
          Text("See all" , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[500]),)
        ],),
      ),

      const SizedBox(height: 10,),

      Expanded(child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          Shoe shoe = value.getShoeList()[index];
          return ShoeTile(shoe: shoe , onTap: () => addShoeToCart(shoe),);
        },)),

        Padding(
          padding: const EdgeInsets.only(top: 50.0),
          child: Divider(color: Colors.white,),
        )
     ],
    ),);
  }
}