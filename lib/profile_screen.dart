import 'package:flutter/material.dart';
import 'package:shared_pref/widgets/star_rating.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key,required this.age,required this.statusType,
  });
  final int age; 
   final int statusType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children:[
           Image.asset('assets/images/woman_image.jpg'),
           Transform.translate(offset: Offset(0, 100), child: 
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
          
            CircleAvatar(
                  child: Image.asset('assets/images/woman_image.jpg'),
                ),
            Text('wafaa ahmed'),
            StarRating(
              value: 6,
            ),
            Text('Age: $age'),
            Text('status:$statusType'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: (){}, child: Column(
                  children: [
                     Icon(Icons.restaurant, color: Colors.black),
                     Text('Feed'),
                      TextButton(onPressed: (){}, child: Column(
                  children: [
                     Icon(Icons.favorite, color: Colors.black),
                     Text('Pet')
                  
                  ],
        
                )),
                 TextButton(onPressed: (){}, child: Column(
                  children: [
                     Icon(Icons.directions_walk, color: Colors.black),
                     Text('Wake')
                  
                  ],
        
                )),
               
              ],
            )
                ),
              ]
              ),
            
          ],
        ),
           ),
        ]
      ),
    );
  }
}