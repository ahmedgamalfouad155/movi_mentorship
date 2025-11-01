import 'package:flutter/material.dart';
import 'package:movie_mentorship/features/details/presentation/screens/widgets/details_screen_body.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.movie});
  final MovieModel movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Movie Details')),
      body: DetailsScreenBody( movie: movie),
    );
  }
}
