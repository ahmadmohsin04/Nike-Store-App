import 'package:flutter/material.dart';
import 'package:nike/components/bottom_nav_bar.dart';
import 'package:nike/pages/cart.dart';
import 'package:nike/pages/info.dart';
import 'package:nike/pages/intro_page.dart';
import 'package:nike/pages/shop.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  

  int _selectedindex = 0;
  void navigateBottomBar (int index){
    setState(() {
      _selectedindex = index;
    });
  }
  
  final List <Widget> _pages = [

    const ShopPage(),
    const CartPage()

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () { 
                Scaffold.of(context).openDrawer();
            }, 
            
            icon: Icon(Icons.menu));
          }
        ),
        backgroundColor: Colors.grey.shade300,
      ),

 
 drawer: Drawer(
  backgroundColor: Colors.grey[900],
  child: Column(
    children: [
        const SizedBox(height: 60,),
      Container(
        height: 180, // Adjust height to match your desired header size
        color: Colors.grey[900], // Match Drawer background
        child: Image.asset(
          'lib/photos/nike.png',
          color: Colors.white,
          fit: BoxFit.contain,
          alignment: Alignment.center,
        ),
      ),
      // Divider(color: Colors.grey[800]),
        
        const SizedBox(height: 30,),


      Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: ListTile(
            leading: Icon(Icons.home,color: Colors.white,),
            title: Text('Home' , style: TextStyle(
              color: Colors.white
            ),),
          
          ),
        ),
      ),

        Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) => Info()));
          },
          child: ListTile(
            leading: Icon(Icons.info,color: Colors.white,),
            title: Text('Info' , style: TextStyle(
              color: Colors.white
            ),),
          
          ),
        ),
      ),

        const SizedBox(height: 370,),
        Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) => IntroPage(),));
          },
          child: ListTile(
            leading: Icon(Icons.logout,color: Colors.white,),
            title: Text('Logout' , style: TextStyle(
              color: Colors.white
            ),),
          
          ),
        ),
      ),
    ],


  ),

),

      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      body: _pages[_selectedindex],
    );
  }
}