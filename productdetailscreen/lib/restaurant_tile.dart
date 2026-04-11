import 'package:flutter/material.dart';

class RestaurantTile extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String description;
  final String rating;
  final String distance;
  final String deliveryTime;

  const RestaurantTile({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.rating,
    required this.distance,
    required this.deliveryTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: Row(
        children: [

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageUrl,
              height: 80,
              width: 80,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: 10),

          /// TEXT SECTION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// NAME
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 5),

                /// DESCRIPTION
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                SizedBox(height: 5),

                /// INFO ROW
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 14),
                    SizedBox(width: 3),
                    Text(rating),

                    SizedBox(width: 10),
                    Text(distance),

                    SizedBox(width: 10),
                    Text(deliveryTime),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}