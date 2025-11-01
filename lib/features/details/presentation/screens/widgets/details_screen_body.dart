import 'package:flutter/material.dart';
import 'package:movie_mentorship/core/theme/colors.dart';
import 'package:movie_mentorship/core/theme/styles.dart';
import 'package:movie_mentorship/core/widgets/custom_buton.dart';
import 'package:movie_mentorship/features/details/presentation/screens/widgets/details_image_widget.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';

class DetailsScreenBody extends StatelessWidget {
  const DetailsScreenBody({super.key, required this.movie});
  final MovieModel movie;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailsImageWidget(imageUrl: movie.posterUrl!),
            const SizedBox(height: 10),
            Text(movie.title, style: AppStyles.textStyle18Bold(context)),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 15),
                Text(
                  "${movie.rating}",
                  style: AppStyles.textStyle15W400Grey(context),
                ),
                const SizedBox(width: 30),
                CustomButton(
                  bacgrouncColor: context.appColors.greyMoonlight,
                  text: "Sci-Fi",
                  onPressed: () {},
                  width: 70,
                  height: 30,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text("Description", style: AppStyles.textStyle16W600(context)),
            const SizedBox(height: 10),
            Text(movie.overview, style: AppStyles.textStyle12GreyW400(context)),
          ],
        ),
      ),
    );
  }
}
