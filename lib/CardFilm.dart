import 'package:flutter/material.dart';
import 'package:fluttertest/FilmDetails.dart';

class CardFilm extends StatelessWidget {
  final String title;
  final String image;
  final String description;
  final String price;

  const CardFilm({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FilmDetails(
              title: title,
              image: image,
              description: description,
              price: price,
            ),
          ),
        );
      },
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Image.asset("assets/$image", width: double.infinity, height: 200, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const Icon(Icons.star, size: 30, color: Colors.amber),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}