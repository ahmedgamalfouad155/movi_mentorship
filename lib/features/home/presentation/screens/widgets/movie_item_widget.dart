import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movie_mentorship/core/theme/colors.dart';
import 'package:movie_mentorship/core/theme/styles.dart';
import 'package:movie_mentorship/core/widgets/custom_buton.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';

class MovieItemWidget extends StatelessWidget {
  final MovieModel movie;

  const MovieItemWidget({super.key, required this.movie});

  @override
  Widget build(BuildContext context) { 
    return Container(
      height: MediaQuery.of(context).size.height / 5,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: context.appColors.greyBackground,
        boxShadow: [
          BoxShadow(
            color: context.appColors.grey,
            spreadRadius: .5,
            blurRadius: .51,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: context.appColors.greyNavBar,
            ),
            child: CachedNetworkImage(
              imageUrl: 'https://image.tmdb.org/t/p/w500${movie.posterUrl}',
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => const Icon(Icons.error),
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  movie.title,
                  style: AppStyles.textStyle16W600(context),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange),
                    const SizedBox(width: 5),
                    Text(
                      "${movie.rating.toStringAsFixed(1)}/10",
                      style: AppStyles.textStyle15W400Grey(context),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                CustomButton(
                  text: "Movie",
                  onPressed: () {},
                  width: 70,
                  height: 30,
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 17,
            color: context.appColors.grey,
          ),
        ],
      ),
    );
  }
}
