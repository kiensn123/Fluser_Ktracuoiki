import 'package:flutter/material.dart';
import '../models/place_model.dart';

class PopularPlaceItem extends StatelessWidget {
  final Place place;

  const PopularPlaceItem({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              place.imageUrl,
              height: 200,
              width: 160,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              place.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: Icon(
              Icons.favorite,
              color: place.isFavorite ? Colors.red : Colors.white,
            ),
          )
        ],
      ),
    );
  }
}
