import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/event/WatchlistEvent.dart';
import 'features/watchlist/bloc/WatchlistBloc.dart';
import 'features/watchlist/view/WatchlistPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: BlocProvider(
          create: (_) => WatchlistBloc()..add(LoadWatchlist()),
          child: const WatchlistPage(),
        ));
  }
}
