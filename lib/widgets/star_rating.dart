import 'package:flutter/material.dart';

class Star extends StatelessWidget {
  const Star({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.star, size: 25);
  }
}

class StarRating extends StatelessWidget {
  const StarRating({super.key,required this.value});
  final int value ;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 25,width: 25,
      child:Row(
        children:List.generate(6, (index){
          return Star();

        }),
      )
    );
  }
}