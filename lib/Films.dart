import 'package:flutter/material.dart';
import 'package:fluttertest/CardFilm.dart';

class MyFilms extends StatefulWidget {
  const MyFilms({super.key});

  @override
  State<MyFilms> createState() => _MyFilmsState();
}

class _MyFilmsState extends State<MyFilms> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Films")),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            CardFilm(
              title: "House Of Dead",
              image: "HouseOfDead.jpg",
              description: "The House of the Dead and its 2022 remake take place in 1998...",
              price: "300 DT",
            ),
            CardFilm(
              title: "The Grudge",
              image: "thegrudge.jpg",
              description: "This is the description of Another Movie...",
              price: "250 DT",
            ),
            CardFilm(
              title: "The Abyss",
              image: "theabyss.jpg",
              description: "Description for Movie 3...",
              price: "200 DT",
            ),
            CardFilm(
              title: "Ice Road",
              image: "iceroad.jpg",
              description: "Description for Movie 4...",
              price: "150 DT",
            ),
          ],
        ),
      ),
    );
  }
}