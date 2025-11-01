import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_mentorship/core/widgets/custom_buton.dart';
import 'package:movie_mentorship/features/details/presentation/screens/details_screen.dart';
import 'package:movie_mentorship/features/home/presentation/manager/movie_cubit/movie_cubit.dart';
import 'package:movie_mentorship/features/home/presentation/screens/widgets/movie_item_widget.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Stack(
        children: [
          BlocBuilder<MovieCubit, MovieState>(
            builder: (context, state) {
              if (state is MovieLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is MovieLoaded) {
                final movies = state.movies;
                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: movies.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DetailsScreen(movie: movie),
                          ),
                        );
                      },
                      child: MovieItemWidget(movie: movie),
                    );
                  },
                );
              } else if (state is MovieError) {
                return Center(child: Text(state.message));
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          Positioned(
            bottom: 0,
            right: 10,
            left: 10,
            child: CustomButton(
              text: "Add More Movies",
              onPressed: () {
                final cubit = context.read<MovieCubit>();
                final nextPage = cubit.currentPage + 1;
                cubit.fetchMovies(page: nextPage, isLoadMore: true);
              },
            ),
          ),
        ],
      ),
    );
  }
}
