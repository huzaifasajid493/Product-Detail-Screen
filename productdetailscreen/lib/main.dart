import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DetailsView(),
    );
  }
}

class DetailsView extends StatelessWidget {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: 10),

            /// TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(Icons.arrow_back),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Details",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            /// IMAGE SECTION (FIXED 🔥)
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 180,
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                
                Positioned(
                  top: -40,
                  child: Image.network(
                    "https://images.unsplash.com/photo-1594007654729-407eedc4be65?w=500",
                    height: 190,
                    fit: BoxFit.contain,
                  ),
                ),

                Positioned(
                  right: 30,
                  bottom: 20,
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(Icons.favorite_border),
                  ),
                ),
              ],
            ),

            SizedBox(height: 60),

            
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 10, color: Colors.red),
                    SizedBox(width: 5),
                    Text("Uttora Coffe House"),
                  ],
                ),
              ),
            ),

            SizedBox(height: 15),

            /// TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Pizza Calzone European",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            /// DESCRIPTION
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Prosciutto e funghi is a pizza variety that is topped with tomato sauce.",
                style: TextStyle(color: Colors.grey),
              ),
            ),

            SizedBox(height: 15),

            /// RATING
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 18),
                  SizedBox(width: 5),
                  Text("4.7"),
                  SizedBox(width: 15),
                  Text("Free"),
                  SizedBox(width: 15),
                  Icon(Icons.access_time, size: 18),
                  SizedBox(width: 5),
                  Text("20 min"),
                ],
              ),
            ),

            SizedBox(height: 10),

            /// SIZE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "SIZE:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildSize("10\"", false),
                  _buildSize("14\"", true),
                  _buildSize("16\"", false),
                ],
              ),
            ),

            SizedBox(height: 20),

            /// INGREDIENTS
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "INGREDIENTS",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildCircleIcon(Icons.egg),
                  _buildCircleIcon(Icons.local_pizza),
                  _buildCircleIcon(Icons.fastfood),
                  _buildCircleIcon(Icons.icecream),
                ],
              ),
            ),

            SizedBox(height: 30),

            /// PRICE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    "\$32",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    child: Row(
                      children: [
                        Icon(Icons.remove, color: Colors.white),
                        SizedBox(width: 10),
                        Text("2",
                            style: TextStyle(color: Colors.white)),
                        SizedBox(width: 10),
                        Icon(Icons.add, color: Colors.white),
                      ],
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSize(String text, bool selected) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.orange : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }

  Widget _buildCircleIcon(IconData icon) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(100),
      ),
      child: Icon(icon, size: 20),
    );
  }
}