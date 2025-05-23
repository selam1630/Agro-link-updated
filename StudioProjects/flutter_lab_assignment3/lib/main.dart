import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_lab_assignment3/viewmodel/album_bloc/album_event.dart';
import 'package:flutter_lab_assignment3/viewmodel/theme_cubit/theme_cubit.dart';

import 'data/repositories/album_repository.dart';
import 'data/services/api_service.dart';
import 'viewmodel/album_bloc/album_bloc.dart';
import 'app_router.dart';

void main() {
  final dio = Dio();
  final apiService = ApiService(dio);
  final albumRepository = AlbumRepository(apiService: apiService);

  runApp(MyApp(albumRepository: albumRepository));
}

class MyApp extends StatefulWidget {
  final AlbumRepository albumRepository;

  const MyApp({super.key, required this.albumRepository});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(albumRepository: widget.albumRepository);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => AlbumBloc(widget.albumRepository)..add(FetchAlbums())),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Album App',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              primarySwatch: Colors.deepPurple,
              textTheme: const TextTheme(
                titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                bodyMedium: TextStyle(fontSize: 16),
              ),
              scaffoldBackgroundColor: Colors.grey[100],
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            themeMode: themeMode,
            routerConfig: _appRouter.router, // ✅ Reuse the same router
          );
        },
      ),
    );
  }
}
