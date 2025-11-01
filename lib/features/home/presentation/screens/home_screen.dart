import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_mentorship/core/theme/styles.dart';
import 'package:movie_mentorship/features/home/data/services/movie_service.dart';
import 'package:movie_mentorship/features/home/presentation/manager/movie_cubit/movie_cubit.dart';
import 'package:movie_mentorship/features/home/presentation/screens/widgets/home_screen_body.dart';
import 'package:movie_mentorship/features/home/presentation/manager/theme_cubit/theme_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          children: [
            Icon(Icons.movie_creation_outlined),
            SizedBox(width: 10),
            Text(
              'Movies',
              style: AppStyles.textStyle16W600(
                context,
              ).copyWith(color: Colors.white),
            ),
          ],
        ),
        actions: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              final isDark = themeMode == ThemeMode.dark;

              return IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () {
                  themeCubit.toggleTheme(!isDark);
                },
              );
            },
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) => MovieCubit(MovieServiceImpl())..fetchMovies(),
        child: const HomeScreenBody(),
      ),
    );
  }
}
