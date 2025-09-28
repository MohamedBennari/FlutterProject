import 'package:flutter/material.dart';
import 'package:fluttertest/CardFilm.dart';
import 'package:fluttertest/models/Film.dart';
import 'package:fluttertest/widgets/BottomBar.dart';

class MyFilms extends StatefulWidget {
  const MyFilms({super.key});

  @override
  State<MyFilms> createState() => _MyFilmsState();
}

class _MyFilmsState extends State<MyFilms> {
  // Liste des films
  final List<Film> films = [
    Film(
      title: "House Of Dead",
      image: "HouseOfDead.jpg",
      description: "The House of the Dead and its 2022 remake take place in 1998...",
      price: "300 DT",
    ),
    Film(
      title: "The Grudge",
      image: "thegrudge.jpg",
      description: "This is the description of Another Movie...",
      price: "250 DT",
    ),
    Film(
      title: "The Abyss",
      image: "theabyss.jpg",
      description: "Description for Movie 3...",
      price: "200 DT",
    ),
    Film(
      title: "Ice Road",
      image: "iceroad.jpg",
      description: "Description for Movie 4...",
      price: "150 DT",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Films")),
      body: ListView.builder(
        itemCount: films.length,
        itemBuilder: (context, index) {
          final film = films[index];
          return CardFilm(
            title: film.title,
            image: film.image,
            description: film.description,
            price: film.price,
          );
        },
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}